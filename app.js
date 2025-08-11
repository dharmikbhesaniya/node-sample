// Importing required packages
import express from "express";

const app = express();

// Define the port
const PORT = process.env.PORT || 3000;

// Define a route handler for the root path
app.get("/", (req, res) => {
  res.send("Hello from app"); // Correct way to send response
});

// Start the Express server
app.listen(PORT, () => {
  console.log(`The application is running on port ${PORT}`);
});
