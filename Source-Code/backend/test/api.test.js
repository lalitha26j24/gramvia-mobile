const assert = require('node:assert/strict');
const { test } = require('node:test');
const jwt = require('jsonwebtoken');

const { authenticate, authorize } = require('../src/middleware/auth');

function mockRes() {
  return {
    statusCode: 200,
    body: null,
    status(code) {
      this.statusCode = code;
      return this;
    },
    json(payload) {
      this.body = payload;
      return this;
    },
  };
}

test('authenticate rejects missing Bearer token with 401', () => {
  const req = { headers: {} };
  const res = mockRes();
  let nextCalled = false;
  authenticate(req, res, () => {
    nextCalled = true;
  });
  assert.equal(nextCalled, false);
  assert.equal(res.statusCode, 401);
});

test('authenticate accepts valid JWT token and attaches user', () => {
  process.env.JWT_SECRET = 'test-secret';
  const token = jwt.sign({ id: 'u1', role: 'citizen' }, process.env.JWT_SECRET);
  const req = { headers: { authorization: `Bearer ${token}` } };
  const res = mockRes();
  let nextCalled = false;
  authenticate(req, res, () => {
    nextCalled = true;
  });
  assert.equal(nextCalled, true);
  assert.equal(req.user.role, 'citizen');
});

test('authorize blocks unauthorized role with 403', () => {
  const req = { user: { role: 'citizen' } };
  const res = mockRes();
  let nextCalled = false;
  authorize('admin')(req, res, () => {
    nextCalled = true;
  });
  assert.equal(nextCalled, false);
  assert.equal(res.statusCode, 403);
});

test('authorize allows admin role', () => {
  const req = { user: { role: 'admin' } };
  const res = mockRes();
  let nextCalled = false;
  authorize('moderator', 'admin')(req, res, () => {
    nextCalled = true;
  });
  assert.equal(nextCalled, true);
});
