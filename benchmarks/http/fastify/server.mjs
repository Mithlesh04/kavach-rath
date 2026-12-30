// Fastify, one process per core (cluster): decision 0008's routes.
// Needs `npm install` in this folder first (node_modules is git-ignored).
import cluster from "node:cluster";
import os from "node:os";
import Fastify from "fastify";

const [host, port] = (process.env.ADDR || "127.0.0.1:18083").split(":");

if (cluster.isPrimary) {
  for (let i = 0; i < os.availableParallelism(); i++) cluster.fork();
} else {
  const app = Fastify({ logger: false });
  app.get("/plaintext", (req, reply) => {
    reply.type("text/plain").send("Hello, World!");
  });
  app.get("/json", () => ({ message: "Hello, World!" }));
  await app.listen({ host, port: Number(port) });
}
