const express = require('express');
const Content = require('../models/Content');
const { authenticate, authorize } = require('../middleware/auth');

const router = express.Router();

router.get('/', async (req, res) => {
  const { type, language, verification } = req.query;
  const filter = {};
  if (type) filter.type = type;
  if (language) filter.language = language;
  if (verification) filter.verification = verification;
  const items = await Content.find(filter).sort({ updatedAt: -1 });
  res.json(items);
});

router.post('/', authenticate, authorize('moderator', 'admin'), async (req, res) => {
  try {
    const item = await Content.create({ ...req.body, updatedBy: req.user.id });
    res.status(201).json(item);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

router.patch('/:id/verify', authenticate, authorize('admin'), async (req, res) => {
  const { verification } = req.body;
  const item = await Content.findByIdAndUpdate(
    req.params.id,
    { verification, updatedBy: req.user.id },
    { new: true, runValidators: true }
  );
  if (!item) return res.status(404).json({ error: 'Content not found' });
  res.json(item);
});

module.exports = router;
