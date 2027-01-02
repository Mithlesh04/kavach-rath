---
title: "04-chat"
nav_order: 4
parent: Examples
---

{% raw %}
# 04-chat

Real time with typed messages: a chat over WebSockets whose clients share a room (`room.talk`), so what anyone says reaches every chat client, and a feed of server-sent events that hears it too. Every message kind is a union variant, so a `match` covers them all; a message that isn't one of them is skipped instead of crashing anything.

```
kavach run --native src/main.kav
```

Then connect a WebSocket client to `ws://127.0.0.1:8095/chat` and send `{"Say":{"text":"hi"}}`, or read `http://127.0.0.1:8095/feed` (for example `curl -N`).

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/04-chat/src/main.kav) | The chat, the feed and the routes |

{% endraw %}
