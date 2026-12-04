const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/freelancers', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM v_freelancer_project_summary');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/projects', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM v_project_payment_summary');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/clients', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM v_client_project_summary');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/find-freelancers', async (req, res) => {
  if (!req.query.skill) {
    return res.status(400).json({ error: 'skill is required' });
  }
  try {
    const [rows] = await pool.query('CALL sp_find_freelancers_by_skill(?)', [req.query.skill]);
    res.json(rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/revenue', async (req, res) => {
  const { start, end } = req.query;
  if (!start || !end) {
    return res.status(400).json({ error: 'start and end dates are required' });
  }
  try {
    const [rows] = await pool.query('CALL sp_revenue_report(?, ?)', [start, end]);
    res.json(rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;
