require('dotenv').config({ path: require('path').join(__dirname, '.env') });const express = require('express');
const cors = require('cors');
const pool = require('./db');

const app = express();
app.use(cors());
app.use(express.json());

// list frelance
app.get('/api/freelancers', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM freelancer');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// route
app.use('/api/projects', require('./routes/projects'));

app.listen(process.env.PORT, () =>
  console.log(`Server running on http://localhost:${process.env.PORT}`));