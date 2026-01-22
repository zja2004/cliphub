const express = require("express");
const app = express();
app.use(express.json({ limit: "2mb" }));

const TOKEN = process.env.CLIP_TOKEN || "";
let state = { text: "", ts: 0, from: "" }; // last-write-wins

function auth(req, res, next) {
  const h = req.headers.authorization || "";
  if (!TOKEN || h === `Bearer ${TOKEN}`) return next();
  return res.status(401).json({ ok: false, error: "unauthorized" });
}

app.get("/clip", auth, (req, res) => res.json({ ok: true, ...state }));

app.post("/clip", auth, (req, res) => {
  const { text, ts, from } = req.body || {};
  if (typeof text !== "string" || typeof ts !== "number") {
    return res.status(400).json({ ok: false, error: "bad payload" });
  }
  if (ts >= state.ts) state = { text, ts, from: String(from || "") };
  res.json({ ok: true, ...state });
});

app.listen(3001, "0.0.0.0", () => console.log("cliphub on :3001"));
