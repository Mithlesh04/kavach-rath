// Node's node:http, one process per core (cluster): decision 0008's routes.
import cluster from "node:cluster";
import http from "node:http";
import os from "node:os";

const [host, port] = (process.env.ADDR || "127.0.0.1:18082").split(":");

if (cluster.isPrimary) {
  for (let i = 0; i < os.availableParallelism(); i++) cluster.fork();
} else {
  http
    .createServer((req, res) => {
      if (req.url === "/plaintext") {
        res.writeHead(200, { "content-type": "text/plain" });
        res.end("Hello, World!");
      } else if (req.url === "/json") {
        res.writeHead(200, { "content-type": "application/json" });
        res.end(JSON.stringify({ message: "Hello, World!" }));
      } else {
        res.writeHead(404);
        res.end();
      }
    })
    .listen(Number(port), host);
}
