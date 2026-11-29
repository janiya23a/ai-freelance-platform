const express = require('express');
const pool = require('../db');
const router = express.Router();

// list slient names
router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT p.project_id, p.title, p.budget, p.deadline, p.status,
              c.org_name AS client
       FROM project p
       JOIN client c ON p.client_id = c.client_id
       ORDER BY p.project_id DESC`
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// one projhects
router.get('/:id', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT * FROM project WHERE project_id = ?', [req.params.id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Project not found' });
    }
    res.json(rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// post a new project 
router.post('/', async (req, res) => {
  const { client_id, service_id, title, description, budget, deadline } = req.body;

  // basic validation
  if (!client_id || !title || !budget || !deadline) {
    return res.status(400).json({ error: 'client_id, title, budget and deadline are required' });
  }

  try {
    const [result] = await pool.query(
      `INSERT INTO project (client_id, service_id, title, description, budget, deadline)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [client_id, service_id || null, title, description || null, budget, deadline]
    );
    res.status(201).json({ project_id: result.insertId, message: 'Project created' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;