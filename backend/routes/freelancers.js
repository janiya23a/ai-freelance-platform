const express = require('express');
const pool = require('../db');
const router = express.Router();

router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT f.freelancer_id, f.full_name, f.email, f.country, f.hourly_rate, f.account_status,
              (SELECT ROUND(AVG(r.rating), 2)
                 FROM review r
                 JOIN assignment a ON a.assignment_id = r.assignment_id
                WHERE a.freelancer_id = f.freelancer_id AND r.reviewer_type = 'Client') AS rating,
              (SELECT GROUP_CONCAT(s.skill_name SEPARATOR ', ')
                 FROM freelancer_skill fs
                 JOIN ai_skill s ON s.skill_id = fs.skill_id
                WHERE fs.freelancer_id = f.freelancer_id) AS skills
       FROM freelancer f
       ORDER BY f.freelancer_id`
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.post('/', async (req, res) => {
  const { full_name, email, phone, country, hourly_rate, bio } = req.body;

  if (!full_name || !email || !hourly_rate) {
    return res.status(400).json({ error: 'full_name, email and hourly_rate are required' });
  }

  try {
    const [result] = await pool.query(
      `INSERT INTO freelancer (full_name, email, phone, country, hourly_rate, bio)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [full_name, email, phone || null, country || 'Sri Lanka', hourly_rate, bio || null]
    );
    res.status(201).json({ freelancer_id: result.insertId, message: 'Freelancer registered' });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(400).json({ error: 'This email is already registered' });
    }
    res.status(400).json({ error: err.message });
  }
});

router.post('/:id/skills', async (req, res) => {
  const { skill_id, proficiency, years_experience } = req.body;

  if (!skill_id) {
    return res.status(400).json({ error: 'skill_id is required' });
  }

  try {
    await pool.query(
      `INSERT INTO freelancer_skill (freelancer_id, skill_id, proficiency, years_experience)
       VALUES (?, ?, ?, ?)
       ON DUPLICATE KEY UPDATE proficiency = VALUES(proficiency),
                               years_experience = VALUES(years_experience)`,
      [req.params.id, skill_id, proficiency || 'Intermediate', years_experience || 0]
    );
    res.status(201).json({ message: 'Skill saved' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;
