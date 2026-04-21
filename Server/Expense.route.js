const express = require('express');
const router = express.Router();
const Expense = require('./Expense.model');

router.post('/add', async (req, res) => {
    try {
        const { title, amount, date, category, description } = req.body;
        const newExpense = new Expense({
            title,
            amount,
            date: date || Date.now(),
            category,
            description
        });
        const savedExpense = await newExpense.save();
        res.status(201).json({ message: 'Expense added successfully', expense: savedExpense });
    } catch (err) {
        console.error(err.message);
        res.status(500).json({ error: 'Server Error' });
    }
});

router.get('/get', async (req, res) => {
    try {
        const expenses = await Expense.find().sort({ date: -1 });
        res.json(expenses);
    } catch (err) {
        console.error(err.message);
        res.status(500).json({ error: 'Server Error' });
    }
});

router.get('/insights', async (req, res) => {
    try {
        const expenses = await Expense.find();
        const totalSpend = expenses.reduce((sum, e) => sum + e.amount, 0);

        const categoryWise = await Expense.aggregate([
            { $group: { _id: "$category", total: { $sum: "$amount" } } }
        ]);

        let topCategoryInsight = "";
        if (categoryWise.length > 0) {
            const top = categoryWise.reduce((prev, curr) => (prev.total > curr.total) ? prev : curr);
            topCategoryInsight = `Most of your spending is on ${top._id.toUpperCase()} ($${top.total.toFixed(2)}).`;
        }

        res.json({
            totalSpend,
            categoryWise,
            insights: [topCategoryInsight].filter(i => i !== "")
        });
    } catch (err) {
        console.error(err.message);
        res.status(500).json({ error: 'Server Error' });
    }
});

module.exports = router;
