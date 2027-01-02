---
title: "01-hello"
nav_order: 1
parent: Examples
---

{% raw %}
# 01-hello

The smallest Rath service: two public routes and the API docs. Walked through in [guide chapter 1](../guide/01-quick-start.html).

```
kavach run --native src/main.kav
curl http://127.0.0.1:8080/greet/anna      # {"message":"hello, anna"}
```

Then open `http://127.0.0.1:8080/docs`.

| File | What |
|---|---|
| [src/main.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/examples/01-hello/src/main.kav) | The whole service |

{% endraw %}
