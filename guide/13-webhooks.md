---
title: "13. Webhooks"
nav_order: 13
parent: Guide
---

{% raw %}
# 13. Webhooks

A webhook is an HTTP `POST` one service sends another when something happens: a payment went through, an order shipped. Rath checks the ones you receive and signs the ones you send. The design is in [decision 0018](../decisions/0018-webhooks-both-ways.html).

## Receiving

Give the sender's check to `app.webhook`:

```kavach
use std.http
use std.time
use auth.webhook
use rath
use rath.{App, Ctx, NoState}

/// Marks the payment paid. A repeat (the same id) changes nothing.
fn on_payment(r: Request, id: String, _: Ctx<NoState>) -> Response {
    // Save `id` with a unique key, and skip the work when it is there.
    http.text(200, "ok")
}

fn service(secret key: Bytes) -> App<NoState> {
    rath.new()
        .webhook("/hooks/payments", r => try webhook.verify(r, key, time.now_ms() / 1_000), on_payment)
}
```

`key` is the sender's secret, read with `webhook.key_of("whsec_…")` from your settings ([chapter 9](09-settings-and-data.html)).

What the route does:

| A request… | Answer |
|---|---|
| Signed with the key, sent in the last five minutes | Your handler's, with the message id |
| With another body, or signed with another key | 401 |
| Recorded and sent again more than five minutes later (a replay) | 401 |
| Without the headers | 401 |
| One of many forged ones from one address | 429 after 10, like failed sign-ins |

A good delivery needs no sign-in, and isn't counted as an attempt, however many a sender sends.

**Drop repeats.** A sender tries again when it gets no answer, so a delivery can come twice. Inside the five-minute window, a recorded request can also be sent again. Keep each message id with a unique key in your database, and do the work only the first time.

**Other senders:**

| Sender | Check |
|---|---|
| Standard Webhooks (Svix, many others) | `webhook.verify(r, key, now)` |
| GitHub | `webhook.verify_github(r, secret.bytes())`, which gives `x-github-delivery`. GitHub sends no timestamp, so dropping repeats is the only replay check |
| Stripe | `webhook.verify_stripe(r, "whsec_…".bytes(), now)` |

Each compares signatures in constant time, so a signature can't be guessed byte by byte. While a sender rotates its secret, it sends two signatures, and `verify` accepts either.

## Sending

Make each subscriber a secret with `webhook.new_secret()`, show it to them once, and keep it in your table of subscribers. Check the address they give with `webhook.target_ok(url)` when they give it.

Each delivery is a job ([chapter 10](10-background-jobs.html)). Add it in the same transaction as the change it is about, so neither is lost:

```kavach
use std.http
use std.json
use std.time
use auth.webhook
use jobs.{Job}

/// One event for one subscriber, kept in the queue until it is delivered.
/// The subscriber's secret stays in your table of subscribers, not here.
type Delivery {
    subscriber: String
    url: String
    event: Json
}

type DeliveryError = Refused | NotDelivered(status: Int) | Network

/// Sends one delivery. A failure is tried again later by `jobs`, with the
/// same `webhook-id` (the job's id), so the subscriber can drop repeats.
fn deliver(d: Delivery, job: Job) ! DeliveryError uses Net, Clock {
    if not webhook.target_ok(d.url) {
        fail DeliveryError.Refused
    }
    const key = webhook.key_of(try secret_for(d.subscriber)) catch _ => fail DeliveryError.Refused
    const body = json.stringify(d.event).bytes()
    let headers = webhook.headers(key, job.id, time.now_ms() / 1_000, body)
    headers.push(Header(name: "content-type", value: "application/json"))
    // No redirects: a subscriber can't send the delivery somewhere else.
    const r = http.request("POST", d.url, headers: headers, body: body, limits: FetchLimits(max_redirects: 0)) catch _ => fail DeliveryError.Network
    if r.status < 200 or r.status > 299 {
        fail DeliveryError.NotDelivered(status: r.status)
    }
}
```

Here `secret_for(subscriber) -> String ! DeliveryError` reads the secret from your table. Register the handler with `jobs.handlers().on<Delivery, DeliveryError>("webhook", deliver)`, and add a delivery with `jobs.add(queue, "webhook", Delivery(…))`. A delivery that fails is tried again with backoff, and buried after its last try. `queue.buried(most)` lists the buried ones, to show a subscriber what they missed.

**What `target_ok` refuses:** plain `http://`, a user name in the address, `localhost`, `.local` and `.internal` names, private, loopback, link-local and shared IPv4 addresses (the cloud's metadata service at `169.254.169.254` among them), IPv6 addresses written out, and numbers that hide an address (`https://2130706433/` is `127.0.0.1`).

It can't see where a name resolves. A subscriber's own domain could point at `10.0.0.5`. Until Kavach can check the address it connects to, also block private addresses for outgoing traffic in your network (egress rules).

{% endraw %}
