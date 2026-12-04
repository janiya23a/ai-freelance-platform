const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT client_id, org_name, contact_name, email, country, account_status FROM client ORDER BY client_id'
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.post('/', async (req, res) => {
  const { org_name, contact_name, email, phone, country } = req.body;

  if (!org_name || !contact_name || !email) {
    return res.status(400).json({ error: 'org_name, contact_name and email are required' });
  }

  try {
    const [result] = await pool.query(
      `INSERT INTO client (org_name, contact_name, email, phone, country)
       VALUES (?, ?, ?, ?, ?)`,
      [org_name, contact_name, email, phone || null, country || 'Sri Lanka']
    );
    res.status(201).json({ client_id: result.insertId, message: 'Client registered' });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(400).json({ error: 'This email is already registered' });
    }
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;
