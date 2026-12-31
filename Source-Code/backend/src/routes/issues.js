const express = require('express');
const Issue = require('../models/Issue');
const { authenticate, authorize } = require('../middleware/auth');

const router = express.Router();

function makeReferenceId() {
  const d = new Date();
  const y = d.getFullYear();
  const m = String(d.getMonth() + 1).padStart(2, '0');
  const day = String(d.getDate()).padStart(2, '0');
  const rand = Math.floor(1000 + Math.random() * 9000);
  return `GRM-${y}${m}${day}-${rand}`;
}

router.get('/', authenticate, async (req, res) => {
  const filter = req.user.role === 'citizen' ? { createdBy: req.user.id } : {};
  const issues = await Issue.find(filter).sort({ createdAt: -1 });
  res.json(issues);
});

router.post('/', authenticate, async (req, res) => {
  try {
    const issue = await Issue.create({
      ...req.body,
      referenceId: makeReferenceId(),
      createdBy: req.user.id,
      status: 'submitted',
    });
    res.status(201).json(issue);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

router.patch('/:id/status', authenticate, authorize('moderator', 'admin'), async (req, res) => {
  const { status } = req.body;
  const issue = await Issue.findByIdAndUpdate(
    req.params.id,
    { status },
    { new: true, runValidators: true }
  );
  if (!issue) return res.status(404).json({ error: 'Issue not found' });
  res.json(issue);
});

module.exports = router;
