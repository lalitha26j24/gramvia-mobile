# Gramvia Backend (Phase 23)

Node.js + Express + MongoDB REST API backend with JWT authentication, role-based access control (`citizen`, `moderator`, `admin`), and authorized integration gateways for AI, Maps, DigiLocker, and BHASHINI.

## Setup
```bash
cd Source-Code/backend
cp .env.example .env
npm install
npm run dev
```

## Endpoints
- `GET /api/health` — Service health check
- `POST /api/auth/register` — Register citizen account
- `POST /api/auth/login` — Sign in and receive JWT token
- `GET /api/issues` — List issues (citizens see own; moderators/admins see all)
- `POST /api/issues` — Submit issue with auto-generated `GRM-YYYYMMDD-XXXX` reference ID
- `PATCH /api/issues/:id/status` — Update status (`moderator` / `admin` only)
- `GET /api/content` — List guides, schemes, announcements, translations
- `POST /api/content` — Create content (`moderator` / `admin` only)
- `PATCH /api/content/:id/verify` — Verify/flag content (`admin` only)
- `GET /api/integrations/status` — Check configuration status for AI, Maps, DigiLocker, BHASHINI
- `POST /api/integrations/ai/assist` — Authorized AI gateway
- `GET /api/integrations/maps/directions?lat=&lng=` — Map directions URL builder
- `GET /api/integrations/digilocker/status` — Authorized DigiLocker status
- `POST /api/integrations/bhashini/translate` — Authorized BHASHINI gateway

## Tests
```bash
node --test test/api.test.js
```
