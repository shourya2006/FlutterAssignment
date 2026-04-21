const express = require("express");
const cors = require("cors");
const mongoose = require("mongoose");
const dotenv = require("dotenv");
const ExpenseRoute = require('./Expense.route');

dotenv.config();

const app = express();

app.use(cors({ origin: ["*"], credentials: true }));
app.use(express.json());

app.use('/api/expense', ExpenseRoute);

const connectMongoose = async () => {
  try {
    const conn = await mongoose.connect(process.env.MongoURI || 'mongodb://localhost:27017/expense_tracker');
    console.log(`Connected to MongoDB: ${conn.connection.host}`);
  } catch (error) {
    console.error(`Error connecting to MongoDB: ${error.message}`);
    process.exit(1);
  }
};

const PORT = 5001;
app.listen(PORT, async () => {
  console.log(`Server is running on port ${PORT}`);
  await connectMongoose();
});
