## 1. Application Name

**Gramvia** — *Your Village. Your Rights. Your Digital Guide.*

**Tech Stack:**
- **Mobile Frontend:** Flutter (Dart `^3.14.3`), Material 3 (`material_ui`), `shared_preferences`
- **Backend API:** Node.js, Express (`^4.19.2`), MongoDB (`mongoose ^8.4.1`), JWT (`jsonwebtoken`), `bcryptjs`, `helmet`, `cors`
- **Testing:** `flutter_test` (Unit & Widget/UI tests), Node built-in test runner (`node --test`)
- **Integrations (Authorized Gateways):** AI Assistant, Maps Directions, DigiLocker OAuth, BHASHINI Translation

---

## 2. Application ID

- **Application ID / Namespace:** `com.example.rainwater_calculator` (configured in `Source-Code/android/app/build.gradle.kts`)
- **Package Name:** `rainwater_calculator` (configured in `Source-Code/pubspec.yaml`)
- **Version:** `1.0.0+1`
- **Target SDK / Java:** Flutter-managed `compileSdk`, `minSdk`, `targetSdk`, Java 17 / Kotlin JVM 17
- **Overview:** Gramvia is a mobile citizen-governance and rainwater collection planning application built with a clean **Material 3** interface. It supports **system Light/Dark themes** as well as **High-Contrast Light/Dark themes**, configurable text scaling (`90%–150%`), reduced-animation mode for low-end Android devices, and responsive layouts across compact phones, standard phones, and tablets.
- **Navigation:** Bottom `NavigationBar` with 6 primary destinations (**Home**, **Calculate**, **Scanner**, **Issues**, **Track**, **Guide**) plus quick-access cards on the **Dashboard** for **Office Finder**, **Village Development & Gram Sabha**, **Citizen Learning Academy**, **Offline & Family Mode**, **Accessibility & Performance**, **Admin Dashboard**, and **Smart Service Journey**.

---

## 3. Application Features

- **Rainwater Calculator & Planner:** Estimate rainwater collection potential and browse calculation history and reference guides.
- **Smart Document Scanner:** Camera scan frame overlay with flash and auto edge-detection toggles, OCR text extraction, rule-based document classification (`ID Card`, `Receipt`, `Certificate`, `Invoice`, `Letter`, `Other`) with confidence scores, editable preview modal, search/category/folder filtering, and encrypted local storage via `SharedPreferences`.
- **Village Issue Reporting:** Submit civic complaints across **Roads**, **Water**, **Drainage**, **Streetlights**, **Garbage**, and **Infrastructure** with photo attachment metadata, ward selection, simulated GPS coordinates, auto-generated `GRM-YYYYMMDD-XXXX` reference IDs, filtering, and status advancement.
- **Application Tracking:** Personal activity history, complaint/application status timelines, follow-up date pickers, reminders, timeliness indicators (`On Track`, `Due Soon`, `Overdue`, `Completed`), notification alerts, and explicit **Verified Official** vs **Local Record** badges.
- **Government Office Finder:** Verified directory of **Panchayat**, **BDO**, **District Collectorate**, and **e-Sevai Centre** offices sorted by distance, with map preview banner, copyable phone/email/address details, available services, and Google Maps directions links.
- **Village Development Explorer & Gram Sabha Companion:** View publicly sourced Panchayat projects, GPDP development plans, and public assets with completion progress bars and source attribution. Includes a Gram Sabha meeting agenda viewer and a local composer for saving citizen questions and suggestions.
- **Citizen Learning Academy:** Interactive modules covering **Citizen Rights (RTI)**, **Gram Sabha**, **Digital Safety**, and step-by-step portal tutorials for **UMANG**, **e-Sevai**, **DigiLocker**, **MyGov**, and **CPGRAMS**, complete with quick quizzes and persistent completion tracking.
- **Offline & Family Mode:** Separate family member profiles with preferred languages, offline guides/saved schemes/checklists, offline complaint drafts per profile, and a synchronization queue with **Sync Now** and last-sync timestamps.
- **Accessibility & Performance:** Persistent app-wide controls for large text scaling (`90%–150%`), **High Contrast Mode**, **Enhanced Screen Reader Labels** (TalkBack `Semantics`), **Low-End Android Mode** (disables heavy animations), **Data Saver**, and responsive screen diagnostics.
- **Admin Dashboard:** PIN-gated secure administration panel (demo PIN: `2026`) with content verification queue (`Verify` / `Flag` for guides, schemes, announcements, and translations), user feedback review, and live analytics KPIs.
- **Smart Service Journey:** Guides citizens from a problem to the right government service and office, calculates an **Application Readiness Score**, flags **Government Information Freshness**, and detects potential **Duplicate Complaints** via token overlap.
- **Backend REST API & Integrations:** Express + MongoDB server (`Source-Code/backend`) providing JWT authentication, role-based access control (`citizen`, `moderator`, `admin`), issue and content endpoints, and authorized gateway checks for AI, Maps, DigiLocker, and BHASHINI.

---

## 4. End Users

- **Rural & Semi-Urban Citizens:** Residents accessing local governance services, schemes, certificates, rainwater planning, and civic issue reporting from mobile devices.
- **Elderly Parents & Families:** Households benefiting from **Family Assistance Mode**, large text scaling, high-contrast themes, simplified navigation, and offline guides.
- **Students & First-Time Digital Users:** Learners using the **Citizen Learning Academy** to understand RTI, Gram Sabha participation, digital safety, and portals like UMANG, e-Sevai, DigiLocker, MyGov, and CPGRAMS.
- **Village Volunteers & Community Facilitators:** Helpers assisting multiple family members with document scanning, readiness checks, and draft complaints.
- **Panchayat Clerks, Moderators & Admins:** Authorized staff verifying content, reviewing feedback, updating complaint statuses, and monitoring analytics via the **Admin Dashboard** and RBAC-protected backend APIs.

---

## 5. Technical Flow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["Load Preferences (AccessibilityController)"]
    B --> C["MaterialApp + Theme (Light / Dark / High Contrast)"]
    C --> D["Bottom NavigationBar (6 Tabs)"]

    D --> D1["Home Dashboard"]
    D --> D2["Rainwater Calculator"]
    D --> D3["Document Scanner"]
    D --> D4["Issue Reporting"]
    D --> D5["Application Tracking"]
    D --> D6["Guide"]

    D1 --> E1["Office Finder"]
    D1 --> E2["Village Development & Gram Sabha"]
    D1 --> E3["Citizen Learning Academy"]
    D1 --> E4["Offline & Family Mode"]
    D1 --> E5["Accessibility & Performance"]
    D1 --> E6["Admin Dashboard (PIN Gate)"]
    D1 --> E7["Smart Service Journey"]

    D3 --> F["OCR & Rule-Based Classification"]
    D4 --> G["Generate GRM-YYYYMMDD-XXXX + GPS"]
    D5 --> H["Timeliness & Verified vs Local Status"]
    E7 --> I["Readiness Score & Duplicate Check"]

    F --> J["Local Storage (SharedPreferences)"]
    G --> J
    H --> J
    E4 --> J

    J --> K["Optional Backend Sync (REST API)"]
    K --> L["Express + MongoDB (JWT & RBAC)"]
    L --> M["Authorized Gateways: AI, Maps, DigiLocker, BHASHINI"]
```

1. **App Launch & Theme Initialization:** `main.dart` launches `RainWaterApp` (`lib/app.dart`), which loads persisted preferences via `AccessibilityController` (text scale, high contrast, low-end mode, data saver, screen reader labels) and wraps the `MaterialApp` in `AnimatedBuilder` + `MediaQuery`.
2. **Navigation & Dashboard Entry:** The user navigates through the 6-tab bottom `NavigationBar` (`IndexedStack` preserves tab state) or opens secondary feature screens (`OfficeFinderScreen`, `VillageDevelopmentScreen`, `LearningAcademyScreen`, `OfflineFamilyScreen`, `AccessibilitySettingsScreen`, `AdminDashboardScreen`, `SmartJourneyScreen`) from `DashboardScreen`.
3. **Local Data & Offline Persistence:** Feature services (`DocumentScannerService`, `IssueReportingService`, `TrackingService`, `VillageDevelopmentService`, `AcademyService`, `OfflineFamilyService`) read/write JSON-serialized records to device storage via `SharedPreferences`. Draft complaints, checklists, saved schemes, and family profiles remain usable without internet connectivity.
4. **Core Feature Actions:**
   - **Scanning & Classification:** Capturing a scan triggers OCR extraction, rule-based classification with confidence scoring, encrypted local persistence, and preview editing.
   - **Issue Reporting & Tracking:** Submitting a complaint generates a `GRM-YYYYMMDD-XXXX` reference ID with GPS coordinates and photo metadata. Tracked items compute timeliness (`On Track`, `Due Soon`, `Overdue`, `Completed`) and distinguish **Verified Official** records from **Local Records**.
   - **Smart Journey & Readiness:** Checking off required documents updates the **Application Readiness Score**, verifies content freshness dates, and checks for duplicate complaint titles.
5. **Authentication & Authorization:**
   - **Client Admin Gate:** `AdminDashboardScreen` requires PIN verification (`AdminService.verifyPin`, demo PIN `2026`) before unlocking moderation and analytics tabs.
   - **Backend Auth & RBAC:** `POST /api/auth/register` and `POST /api/auth/login` hash passwords with `bcryptjs` and issue signed JWTs. Protected routes enforce `authenticate` (`401` if missing/invalid) and `authorize(...roles)` (`403` if role lacks permission) for `citizen`, `moderator`, and `admin`.
6. **Authorized External Integrations:** `/api/integrations/*` routes expose server-side gateways for **AI**, **Maps**, **DigiLocker**, and **BHASHINI**, checking environment credentials before responding and returning `503` when unconfigured so API keys are never exposed in the client app.
7. **Verification & Release Build:**
   - Run Flutter tests: `cd Source-Code && flutter test`
   - Run backend auth/RBAC tests: `cd Source-Code/backend && node --test test/api.test.js`
   - Build Android release APK: `cd Source-Code && flutter build apk --release`
