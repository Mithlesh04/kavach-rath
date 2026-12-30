# 01-hello

The smallest Rath service: two public routes and the API docs. Walked through in [guide chapter 1](../../docs/guide/01-quick-start.md).

```
kavach run --native src/main.kav
curl http://127.0.0.1:8080/greet/anna      # {"message":"hello, anna"}
```

Then open `http://127.0.0.1:8080/docs`.

| File | What |
|---|---|
| [src/main.kav](src/main.kav) | The whole service |
