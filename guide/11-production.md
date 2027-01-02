---
title: "11. Running in Production"
nav_order: 11
parent: Guide
---

{% raw %}
# 11. Running in Production

How to build a Rath service, run it, stop it and watch it. The checklist at the end is what to go through before the first deploy.

## Build once, run the executable

Build a native executable with a release build. It keeps the contracts of `pub` functions only, and a warning stops it:

```
kavach test --deep                            # before a release: many more generated cases
kavach build --release src/main.kav -o service
```

The executable needs only the C library. Build it on the oldest system it should run on: a program built against glibc 2.36 (Debian 12) runs on Debian 12 and anything newer. Kavach can't build for another system yet, so build Linux executables on Linux.

`kavach run` is for development. Never run the interpreter in production.

## Settings and secrets

Read every setting once, at start, with `config` ([chapter 9](09-settings-and-data.html#settings)). Every problem is reported together, and the program should then end with a failure code, so the system that started it sees the deploy failed:

```kavach
const s = settings.load() catch e => {
    print(config.describe(e))
    cli.exit(2)
}
```

- Secrets come from the environment (`c.secret_text`, `env`) and stay secret: they can't be printed or logged ([chapter 5](05-security.html#secrets)). Never put them in the image or in `kavach.toml`.
- Development switches come from settings, off by default: `app.dev_errors(s.dev)` ([chapter 3](03-errors.html)), and the API docs open without sign-in only when a setting says so, as the template's `DOCS_PUBLIC` does.

## HTTPS, here or at a load balancer

Either the service serves TLS itself, or a load balancer in front of it does ([chapter 5](05-security.html#https)):

```kavach
app.tls(cert_pem, s.tls_key)     // HTTPS here, and HSTS
app.hsts()                       // TLS ends at the load balancer: HSTS only
```

Services that call each other use mutual TLS ([chapter 7](07-services.html)).

## Behind a proxy

Behind a proxy or load balancer, every request comes from the proxy's address. Three settings depend on it:

- **Attempt limits,** on by default ([chapter 5](05-security.html#rate-limits)): list the proxies, or every client shares their address and one client's failed sign-ins block everyone's: `app.attempt_limit(limit, proxies: s.proxies)`.

- **Rate limits per client address** must list the proxies, so `x-forwarded-for` is believed from them and from no one else. IPv6 clients count by their `/64`:

  ```kavach
  app.rate_limit(ratelimit.Limit(requests: 100, window_ms: 60_000, burst: 20), by: throttle.By.Address(proxies: s.proxies))
  ```

- **Traces.** By default each request starts a trace of its own, so a client on the internet can't choose trace ids or turn on tracing for everything. Services behind your own gateway say `app.trace(follow: true)` to continue the gateway's trace.

## Limits

Every connection is held to Kavach's `ServeLimits` (Kavach spec 14.11.7). The defaults suit most APIs:

| Limit | Default | Past it |
|---|---|---|
| `max_header_bytes` | 16 KB | 431 |
| `max_body_bytes` | 10 MB | 413, before the body is read |
| `header_timeout` | 10 s | 408 (slow clients) |
| `min_body_rate` | 1,000 bytes/s | 408 |
| `idle_timeout` | 5 s | a kept-open connection is closed |
| `max_connections` | 10,000 | 503 |
| `max_in_flight` | 1,000 requests | 503 with `retry-after` |
| `drain_timeout` | 10 s | the requests under way are cut off at a stop |

Change one with `app.limits(ServeLimits(max_body_bytes: 1_000_000))`. Give uploads their own limits in their raw routes ([uploads](../api/uploads.html)).

## Stopping without dropping requests

On `SIGTERM` or Ctrl+C, `app.run` stops taking new connections (they get 503), finishes the requests under way for up to `drain_timeout`, and then ends. A second signal ends it at once.

Give the system that stops it more time than `drain_timeout`:

- **Docker** waits 10 seconds by default, the same as `drain_timeout`; set `stop_grace_period: 15s` (Compose) or `docker stop -t 15`.
- **Kubernetes** waits 30 seconds (`terminationGracePeriodSeconds`), which is enough.
- **systemd** waits 90 seconds (`TimeoutStopSec`), which is enough.

## Health and readiness

Two public routes, for the load balancer and the orchestrator:

- `/health` says the process is up. It checks nothing else, so a slow database doesn't get the process restarted.
- `/ready` says the service can do its work: it pings the database ([chapter 9](09-settings-and-data.html#ready-or-not)). A load balancer sends traffic only while it says yes.

```yaml
livenessProbe:  { httpGet: { path: /health, port: 8080 } }
readinessProbe: { httpGet: { path: /ready, port: 8080 } }
```

## Logs, traces and metrics

Each request writes one `RequestDone` event and a span, and adds to the `http.server.request.duration` metric ([chapter 9](09-settings-and-data.html#logs-traces-and-metrics)). Send them to your OpenTelemetry collector. Secrets print as `<secret>`, and a request id from outside is used only when it is safe.

## The machine

On Linux, check the machine's settings with the `doctor` package, run as the service runs (the same user and unit): open files, listen backlog, ports for calls out, the clock, CPU security fixes ([doctor](../api/doctor.html)). Each problem it reports comes with the command that fixes it.

## A container

The executable needs only the C library, so a slim image holds it. Build it first, as above, on Debian 12 or older:

```dockerfile
FROM debian:12-slim
RUN useradd --system --no-create-home service
COPY service /usr/local/bin/service
USER service
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/service"]
```

It runs as a user without rights, and needs no writable disk unless the service writes files. Pass settings and secrets as environment variables, or through your orchestrator's secrets.

## A systemd unit

```ini
[Unit]
Description=Orders service
After=network-online.target

[Service]
ExecStart=/usr/local/bin/service
EnvironmentFile=/etc/service/env
User=service
Restart=on-failure
LimitNOFILE=65536
NoNewPrivileges=true
ProtectSystem=strict

[Install]
WantedBy=multi-user.target
```

`Restart=on-failure` restarts the service after a crash, but not after a clean stop. That is why bad settings should end the program with a failure code. Keep `/etc/service/env` readable by root only.

## Before the first deploy

1. `kavach test --deep` passes, and a test asserts `app.audit() == []` ([chapter 8](08-testing.html#a-security-audit-in-one-line)), as the template's `main.test.kav` does.
2. The reviewer's checklist in [chapter 5](05-security.html#a-review-checklist) is done.
3. Built with `kavach build --release`, on the oldest system it runs on.
4. Development switches are off: `dev_errors`, and docs open without sign-in.
5. HTTPS is served, here or at the load balancer, with HSTS.
6. Behind proxies: `By.Address` and `attempt_limit` list them. Reached from the internet directly: `app.trace(false)`.
7. Behind proxies, `attempt_limit` lists them; an expensive public `GET` has a rate limit of its own.
8. Bad settings end the program with a failure code.
9. The orchestrator waits longer than `drain_timeout` before it kills the process.
10. `/health` and `/ready` are wired to the load balancer and the orchestrator.
11. Logs, traces and metrics reach your collector.
12. `doctor` reports no problems on the machine.

{% endraw %}
