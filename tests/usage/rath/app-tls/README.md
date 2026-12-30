# rath.App.tls

`app.tls(cert: String, secret key: String, clients: String = "") -> App<S>` serves the app over TLS with a PEM certificate chain and its private key (a `secret` parameter), HTTP/2 or HTTP/1.1 as the client chooses. With `clients`, a certificate authority, every client needs a certificate it signed (mutual TLS). It turns on HSTS for two years. It `require`s both PEM texts. Documented in [guide 5](../../../../docs/guide/05-security.md#https), [guide 7](../../../../docs/guide/07-services.md), [decision 0006](../../../../docs/decisions/0006-services-talk-over-mutual-tls.md) and the [rath README](../../../../packages/rath/README.md).

`handle` reads no certificate, so the cases give placeholder PEM text, as `packages/rath/src/setup.test.kav` does. Serving over TLS needs a real certificate and a listening server; see Open questions.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-turns-on-hsts](basic-turns-on-hsts.kav) | basic | positive | `strict-transport-security: max-age=63072000; includeSubDomains` |
| n/a | forms | | a method with one form |
| [inputs-with-clients](inputs-with-clients.kav) | inputs | positive | With `clients` for mutual TLS |
| n/a | chain | | `tls` gives the app; every case chains it |
| [edges-hsts-on-every-answer.cases.toml](edges-hsts-on-every-answer.cases.toml) | edges | positive, 3 rows | HSTS on 404, 405 and 400 answers too |
| [misuse-cert-as-bytes](misuse-cert-as-bytes.kav) | misuse | negative | Bytes where the PEM text goes |
| [misuse-clients-misnamed](misuse-clients-misnamed.kav) | misuse | negative | `ca:` is not a parameter |
| [fails-empty-pem.cases.toml](fails-empty-pem.cases.toml) | fails | failure, 3 rows | An empty certificate or key: the `require` panics |
| [attack-http-origin-over-tls](attack-http-origin-over-tls.kav) | attack | failure | With cookie sign-in, an `http://` page on its own host is refused; the `https://` one is not |
| n/a | places | | `tls` has no capability; `run`, which listens, uses `Net` (see [app-run](../app-run/README.md)) |
| n/a | stages | | its `require` compares no parameter with a number: a panic at every stage |
