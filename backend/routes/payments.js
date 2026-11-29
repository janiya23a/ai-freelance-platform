const express = require('express');
const pool = require('../db');
const router = express.Router();

// all assignments with amounts
router.get('/assignments', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT a.assignment_id, p.title, f.full_name AS freelancer,
              a.agreed_amount, a.paid_amount, a.outstanding_amount, a.status
       FROM assignment a
       JOIN project p ON a.project_id = p.project_id
       JOIN freelancer f ON a.freelancer_id = f.freelancer_id
       ORDER BY a.assignment_id`
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

//  payments of one assignment
router.get('/assignment/:id', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT payment_id, amount, payment_date, method, status
       FROM payment WHERE assignment_id = ? ORDER BY payment_id`,
      [req.params.id]
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

//   record a payment
router.post('/', async (req, res) => {
  const { assignment_id, amount, method, status } = req.body;

  if (!assignment_id || !amount) {
    return res.status(400).json({ error: 'assignment_id and amount are required' });
  }

  try {
    const [result] = await pool.query(
      `INSERT INTO payment (assignment_id, amount, method, status)
       VALUES (?, ?, ?, ?)`,
      [assignment_id, amount, method || 'Bank Transfer', status || 'Pending']
    );
    res.status(201).json({ payment_id: result.insertId, message: 'Payment recorded' });
  } catch (err) {
    if (err.code === 'ER_CHECK_CONSTRAINT_VIOLATED') {
      return res.status(400).json({ error: 'Payment is more than the outstanding amount' });
    }
    res.status(400).json({ error: err.message });
  }
});

// mark a Pending payment as Paid 
router.post('/:id/pay', async (req, res) => {
  try {
    const [result] = await pool.query(
      `UPDATE payment SET status = 'Paid'
       WHERE payment_id = ? AND status = 'Pending'`,
      [req.params.id]
    );
    if (result.affectedRows === 0) {
      return res.status(404).json({ error: 'Pending payment not found' });
    }
    res.json({ message: 'Payment marked as Paid' });
  } catch (err) {
    if (err.code === 'ER_CHECK_CONSTRAINT_VIOLATED') {
      return res.status(400).json({ error: 'Payment is more than the outstanding amount' });
    }
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;