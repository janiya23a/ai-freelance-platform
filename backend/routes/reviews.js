const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT r.review_id, r.assignment_id, p.title AS project,
              f.full_name AS freelancer, c.org_name AS client,
              r.reviewer_type, r.rating, r.comment, r.review_date
       FROM review r
       JOIN assignment a ON a.assignment_id = r.assignment_id
       JOIN project p ON p.project_id = a.project_id
       JOIN freelancer f ON f.freelancer_id = a.freelancer_id
       JOIN client c ON c.client_id = p.client_id
       ORDER BY r.review_id DESC`
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.post('/', async (req, res) => {
  const { assignment_id, reviewer_type, rating, comment } = req.body;

  if (!assignment_id || !reviewer_type || !rating) {
    return res.status(400).json({ error: 'assignment_id, reviewer_type and rating are required' });
  }
  if (rating < 1 || rating > 5) {
    return res.status(400).json({ error: 'Rating must be between 1 and 5' });
  }

  try {
    const [rows] = await pool.query(
      'SELECT status FROM assignment WHERE assignment_id = ?', [assignment_id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Assignment not found' });
    }
    if (rows[0].status !== 'Completed') {
      return res.status(400).json({ error: 'You can only review a completed assignment' });
    }

    const [result] = await pool.query(
      `INSERT INTO review (assignment_id, reviewer_type, rating, comment)
       VALUES (?, ?, ?, ?)`,
      [assignment_id, reviewer_type, rating, comment || null]
    );
    res.status(201).json({ review_id: result.insertId, message: 'Review saved' });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(400).json({ error: 'This side has already reviewed this assignment' });
    }
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;
