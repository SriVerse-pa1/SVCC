# AuraCold Connect (SVCC-45) — Project Status

## 1. What Is Built

AuraCold Connect is a cold-chain vaccine carrier monitoring and intelligence platform built on React + Vite (frontend) and Node.js / Express + SQLite (backend). The system supports three dedicated operational roles and full English / Telugu bilingual localization:

### Roles & Interfaces
1. **Worker / ASHA Field Assistant (`/worker`)**
   - Live carrier temperature hero badge with 5-second polling and real-time excursion alert banner.
   - District immunization coverage card for Guntur and AP districts (Full, BCG, DPT3, Polio, Measles, and computed Coverage Gap = `100 - Full%`) sourced from DLHS-IV (2012-13).
   - Dynamic trip lifecycle management (Start Trip, End Trip with automatic Min/Max/Avg temp summary and confetti).
   - Live delivery tracking with dynamic ETA computed directly from active trip elapsed duration and planned delivery window (no hardcoded ETAs).
   - Priority delivery confirmation screen with an immunization gap-sorted district dropdown and manual entry fallback.
   - Active vaccine batch tracking and offline-capable alert acknowledgement.

2. **Supervisor / PHC Head Command (`/head`)**
   - Real-time fleet health overview (Optimal, Warning, Critical) and active carrier tracking across sub-centers and villages.
   - Comprehensive district comparison interactive charts (Top 10 / Bottom 10 by coverage gap) with an indicator switcher (Full, BCG, DPT3, Polio3, Measles) and AP state average reference.
   - Guntur district target spotlight with multi-antigen breakdown.
   - Worker performance tracking with a DLHS-IV District Benchmark column comparing local performance against the state average.
   - Incident log with calculated excursion durations and supervisor acknowledgement.
   - Real-data CSV compliance and telemetry report streaming export.

3. **System Administrator (`/admin`)**
   - Telemetry simulator control panel with dynamic frequency adjustment, excursion injector, and 2-8°C threshold configuration.
   - Carrier inventory management (CRUD) with PCM type tracking and assigned routes.
   - User management for field workers and supervisors with role guard boundaries (`requireRole` middleware).
   - Real Datasets Metadata card backed by `/api/admin/datasets` and the `dataset_meta` SQLite table.
   - NITI Aayog state-by-state immunization comparison and MoSPI 12-year national progress trend charts.
   - Fleet analytics with average trip duration computed directly from completed field trips.
   - Dynamic notification center displaying real carrier excursions and dataset sync logs.

4. **Progressive Web App (PWA) & Offline Capabilities**
   - Installable PWA with Service Worker pre-caching (`vite-plugin-pwa` with `injectManifest`), web app manifest, and navy (`#031636`), teal (`#2dd4bf`), and gold (`#f59e0b`) branding.
   - Stale-while-revalidate client-side caching for all GET queries (district coverage, state data, carrier info, batch inventory).
   - Persistent client-side IndexedDB offline queue (`svcc_offline_db`) for field delivery confirmations and alert acknowledgements.
   - Deterministic client-generated unique IDs (`DEL-OFF-*`, `ACK-OFF-*`) ensuring strict backend idempotency (duplicate prevention with zero double-counting or duplicate vial deductions).
   - Header status pill displaying `Online`, `Offline`, or `X pending sync` with manual sync trigger.
   - Honest UI: live 5s telemetry and supervisor/admin write actions explicitly require an active connection; when disconnected, cards state `"Connect to refresh"` with `"Last synced: <time>"` provenance.

5. **Optional ESP32 Hardware Integration Layer (`/firmware`)**
   - Arduino C++ firmware (`esp32_carrier.ino`, `config.h`) reading DS18B20 digital temperature probe, battery voltage divider, and magnetic lid reed switch.
   - Dedicated ingestion endpoint `POST /api/telemetry/ingest` authenticated with per-carrier API keys (`X-API-Key`).
   - Configurable environment flag `TELEMETRY_SOURCE=simulator|hardware` (default `simulator`), auto-pausing synthetic drift for carriers transmitting real hardware data.
   - Dynamic UI badges: `"Live from carrier"` (green) when sourced from hardware; `"Simulated demo data"` (amber) when simulated.
   - *Notice: Physical hardware was not physically built; firmware is an architectural reference implementation untested on real physical devices.*

### Localization
- 100% bilingual parity in English (`en`) and Telugu (`te`) across all navigation, controls, data provenance labels, offline banners, and status badges.

---

## 2. Real vs. Simulated Data Architecture

| Category | Source / Implementation | Status | Description |
|:---|:---|:---:|:---|
| **District Immunization Coverage** | **DLHS-IV (2012-13)** | **REAL** | District-level coverage across 14 AP districts and multi-state data (Full, BCG, DPT3, Polio3, Measles, Vitamin A). |
| **State Health Coverage** | **NITI Aayog (2015-16)** | **REAL** | State-level full immunization coverage across 35 Indian states and union territories compared against All-India averages. |
| **National Progress Trends** | **MoSPI (2000-2012)** | **REAL** | 12-year national immunization achievement milestones from the Ministry of Statistics and Programme Implementation. |
| **Dataset Ingestion Metadata** | **SQLite (`dataset_meta`)** | **REAL** | Exact source names, publication years, record counts, and database sync timestamps. |
| **Carrier Telemetry** | **Background Simulator / Optional ESP32** | **SIMULATED (OPTIONAL HW)** | Default simulator models 2–8°C drift, battery drain, PCM ice, and lid events. When optional ESP32 posts to `/api/telemetry/ingest`, carrier state updates to hardware and displays `"Live from carrier"`. Physical device not physically built. |

---

## 3. How to Run

### Prerequisites
- Node.js (v18+)
- npm (v9+)

### Installation
```bash
# 1. Install root dependencies
npm install

# 2. Install backend dependencies
cd backend && npm install && cd ..

# 3. Install frontend dependencies
cd frontend && npm install && cd ..
```

### Database Seeding
Seed real government datasets (DLHS-IV, NITI Aayog, MoSPI) and initial fleet data into SQLite:
```bash
npm run seed:real
```

### Running the Application
```bash
# Start both backend (port 5000) and frontend (port 5173) concurrently:
npm run dev

# Or run separately:
npm run backend    # Express REST API & Telemetry Simulator on http://localhost:5000
npm run frontend   # Vite React UI on http://localhost:5173

# Optional: To test hardware ingestion mode:
# TELEMETRY_SOURCE=hardware npm run backend
```

---

## 4. Verification & Test Results

- **Frontend Production Build (`npm run build`):** **PASS**
  - Bundle size: ~487 kB JS / ~40 kB CSS, PWA service worker with 13 precached entries (539 KiB), 0 errors, 0 warnings.
- **End-to-End System Suite (`backend/scripts/verify_system.js`):** **31 / 31 PASS (100%)**
  - All 31 automated tests verified across Worker, Supervisor, Administrator, Localization, Database integrity, ESP32 Telemetry Ingestion, and Worker Offline Idempotency & Batch Sync.
- **Git Commit Hash:** `9c42993`
