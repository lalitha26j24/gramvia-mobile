const express = require('express');
const { authenticate } = require('../middleware/auth');

const router = express.Router();

router.get('/status', authenticate, (req, res) => {
  res.json({
    ai: { configured: Boolean(process.env.AI_API_KEY) },
    maps: { configured: Boolean(process.env.MAPS_API_KEY) },
    digilocker: {
      configured: Boolean(
        process.env.DIGILOCKER_CLIENT_ID && process.env.DIGILOCKER_CLIENT_SECRET
      ),
    },
    bhashini: { configured: Boolean(process.env.BHASHINI_API_KEY) },
  });
});

router.post('/ai/assist', authenticate, (req, res) => {
  if (!process.env.AI_API_KEY) {
    return res.status(503).json({ error: 'AI integration is not configured on this server' });
  }
  return res.json({ status: 'ok', message: 'Authorized AI gateway ready' });
});

router.get('/maps/directions', authenticate, (req, res) => {
  const { lat, lng } = req.query;
  if (!lat || !lng) {
    return res.status(400).json({ error: 'lat and lng query parameters are required' });
  }
  return res.json({
    configured: Boolean(process.env.MAPS_API_KEY),
    directionsUrl: `https://www.google.com/maps/dir/?api=1&destination=${encodeURIComponent(
      `${lat},${lng}`
    )}`,
  });
});

router.get('/digilocker/status', authenticate, (req, res) => {
  if (!process.env.DIGILOCKER_CLIENT_ID || !process.env.DIGILOCKER_CLIENT_SECRET) {
    return res.status(503).json({ error: 'DigiLocker OAuth credentials not configured' });
  }
  return res.json({ status: 'ready', authorized: true });
});

router.post('/bhashini/translate', authenticate, (req, res) => {
  if (!process.env.BHASHINI_API_KEY) {
    return res.status(503).json({ error: 'BHASHINI API key not configured' });
  }
  return res.json({ status: 'ok', message: 'Authorized BHASHINI gateway ready' });
});

module.exports = router;
