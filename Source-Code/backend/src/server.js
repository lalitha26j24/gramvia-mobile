require('dotenv').config();

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');

const { connectDB } = require('./config/db');
const authRoutes = require('./routes/auth');
const issueRoutes = require('./routes/issues');
const contentRoutes = require('./routes/content');
const integrationRoutes = require('./routes/integrations');

const app = express();
const PORT = process.env.PORT || 4000;

app.use(helmet());
app.use(cors({ origin: process.env.CORS_ORIGIN || '*' }));
app.use(express.json({ limit: '2mb' }));

app.get('/api/health', (_req, res) => {
  res.json({ ok: true, service: 'gramvia-backend', timestamp: new Date().toISOString() });
});

app.use('/api/auth', authRoutes);
app.use('/api/issues', issueRoutes);
app.use('/api/content', contentRoutes);
app.use('/api/integrations', integrationRoutes);

app.use((err, _req, res, _next) => {
  res.status(err.status || 500).json({ error: err.message || 'Internal server error' });
});

async function start() {
  if (process.env.MONGODB_URI) {
    await connectDB(process.env.MONGODB_URI);
  }
  app.listen(PORT, () => {
    console.log(`Gramvia backend listening on port ${PORT}`);
  });
}

if (require.main === module) {
  start().catch((err) => {
    console.error('Failed to start backend:', err);
    process.exit(1);
  });
}

module.exports = app;
