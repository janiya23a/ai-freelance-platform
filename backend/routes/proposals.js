const express = require('express');
const pool = require('../db');
const router = express.Router();

// GET /api/proposals/project/:projectId : proposals for one project
router.get('/project/:projectId', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT pr.proposal_id, pr.freelancer_id, f.full_name,
              pr.bid_amount, pr.delivery_days, pr.status, pr.submitted_date
       FROM proposal pr
       JOIN freelancer f ON pr.freelancer_id = f.freelancer_id
       WHERE pr.project_id = ?
       ORDER BY pr.bid_amount`,
      [req.params.projectId]
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST /api/proposals : a freelancer submits a proposal
router.post('/', async (req, res) => {
  const { project_id, freelancer_id, bid_amount, delivery_days, cover_letter } = req.body;

  if (!project_id || !freelancer_id || !bid_amount || !delivery_days) {
    return res.status(400).json({
      error: 'project_id, freelancer_id, bid_amount and delivery_days are required'
    });
  }

  try {
    // the project must exist and be Open
    const [proj] = await pool.query(
      'SELECT status FROM project WHERE project_id = ?', [project_id]
    );
    if (proj.length === 0) {
      return res.status(404).json({ error: 'Project not found' });
    }
    if (proj[0].status !== 'Open') {
      return res.status(400).json({ error: 'Project is not open for proposals' });
    }

    const [result] = await pool.query(
      `INSERT INTO proposal (project_id, freelancer_id, bid_amount, delivery_days, cover_letter)
       VALUES (?, ?, ?, ?, ?)`,
      [project_id, freelancer_id, bid_amount, delivery_days, cover_letter || null]
    );
    res.status(201).json({ proposal_id: result.insertId, message: 'Proposal submitted' });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(400).json({ error: 'You already submitted a proposal for this project' });
    }
    res.status(400).json({ error: err.message });
  }
});

// POST /api/proposals/:id/accept : client selects this freelancer
// Creates the assignment. Trigger 1 then sets the project to In Progress.
router.post('/:id/accept', async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT pr.*, p.status AS project_status
       FROM proposal pr
       JOIN project p ON pr.project_id = p.project_id
       WHERE pr.proposal_id = ?`,
      [req.params.id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Proposal not found' });
    }
    const pr = rows[0];
    if (pr.status !== 'Pending') {
      return res.status(400).json({ error: 'Proposal is not pending' });
    }
    if (pr.project_status !== 'Open') {
      return res.status(400).json({ error: 'Project is not open' });
    }

    await pool.query(
      `INSERT INTO assignment (project_id, freelancer_id, proposal_id, agreed_amount)
       VALUES (?, ?, ?, ?)`,
      [pr.project_id, pr.freelancer_id, pr.proposal_id, pr.bid_amount]
    );
    res.status(201).json({ message: 'Freelancer assigned. Project is now In Progress.' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;