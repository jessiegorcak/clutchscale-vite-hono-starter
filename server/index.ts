import { Hono } from "hono";
export const app = new Hono();
app.get("/api/health", (c) => c.json({ ok: true, status: "healthy", stack: "vite-react-hono", timestamp: new Date().toISOString() }));
export default app;
