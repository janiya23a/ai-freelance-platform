const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/skills', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT skill_id, skill_name, category FROM ai_skill ORDER BY skill_name');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/services', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT service_id, service_name, category, base_price FROM ai_service ORDER BY service_name');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;
