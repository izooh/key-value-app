const express = require('express');
const healthRouter = express.Router();

healthRouter.get('/api/health', (req, res) => {
  res.json({ status: 'OK' });
});

module.exports = healthRouter;