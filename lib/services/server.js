const express = require("express");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

let users = [];

// REGISTER
app.post("/register", (req, res) => {
  const { name, email, password } = req.body;

  if (!name || !email || !password) {
    return res.status(400).json({ error: "Champs manquants" });
  }

  const user = { id: Date.now(), name, email };

  users.push(user);

  res.json({ message: "User registered", user });
});

// GET POSTS
app.get("/posts", (req, res) => {
  res.json([]);
});

app.listen(8000, () => {
  console.log("Server running on port 8000");
});