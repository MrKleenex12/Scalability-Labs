import { Hono } from "hono";
import { serve } from "@hono/node-server";
import { primary } from "./db.js";

type User = { id: number; name: string; bio: string };
type Post = { id: number; user_id: number; body: string; created_at: string };

const app = new Hono();
const sleep = (ms: number) => new Promise((r) => setTimeout(r, ms));

app.get("/health", (c) => c.json({ ok: true }));

app.get("/users/:id", async (c) => {
  const id = Number(c.req.param("id"));
  const { rows } = await primary.query<User>(
    "SELECT id, name, bio FROM users WHERE id = $1",
    [id],
  );
  if (rows.length === 0) return c.json({ error: "not found" }, 404);
  return c.json(rows[0]);
});

// TODO 1: GET  /users/:id/posts
// TODO 2: PATCH /users/:id
// TODO 3: POST /posts
// TODO 4: GET  /feed/:userId

const port = Number(process.env.PORT ?? 3000);
serve({ fetch: app.fetch, port });
console.log(`listening on ${port}`);