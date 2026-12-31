# Gramvia Final Release Notes (Phase 25)

**GRAMVIA** — Making Local Governance Simple, Accessible, Transparent and Citizen-Friendly.

## Release Highlights (Phases 14–25)
- **Phase 14**: Smart Document Scanner (camera UI, OCR extraction, classification, preview, encrypted local vault, folder organization)
- **Phase 15**: Village Issue Reporting (roads, water, drainage, streetlights, garbage, infrastructure, photo, GPS, `GRM-YYYYMMDD-XXXX` reference IDs)
- **Phase 16**: Application Tracking (activity timeline, reminders, follow-up dates, timeliness alerts, explicit Verified Official vs Local Record badges)
- **Phase 17**: Government Office Finder (Panchayat, BDO, District, e-Sevai with map preview, verified contacts, directions link)
- **Phase 18**: Village Development Explorer & Gram Sabha Companion (public projects, plans, assets, sources, meeting agenda, citizen questions/suggestions)
- **Phase 19**: Citizen Learning Academy (RTI, Gram Sabha, digital safety, quizzes, UMANG, e-Sevai, DigiLocker, MyGov, CPGRAMS tutorials)
- **Phase 20**: Offline & Family Mode (separate family profiles, offline guides/schemes/checklists, complaint drafts, sync queue)
- **Phase 21**: Accessibility & Performance (large text scaling, high contrast themes, TalkBack semantics, low-end Android mode, data saver, responsive diagnostics)
- **Phase 22**: Admin Dashboard (PIN-gated content verification, feedback review, analytics KPIs)
- **Phase 23**: Backend & Integrations (Node.js, Express, MongoDB, JWT auth, RBAC, REST APIs, authorized AI/Maps/DigiLocker/BHASHINI gateways)
- **Phase 24**: Testing & QA (Flutter unit tests, widget/UI navigation tests, backend JWT/RBAC tests)
- **Phase 25**: Smart Service Journey (readiness score, information freshness checker, duplicate complaint detection, production release docs)

## Production Build & APK Generation
```bash
cd Source-Code
flutter pub get
flutter test
flutter build apk --release
```
Output APK: `Source-Code/build/app/outputs/flutter-apk/app-release.apk`

## Backend Deployment
```bash
cd Source-Code/backend
cp .env.example .env
npm install
node --test test/api.test.js
npm start
```
