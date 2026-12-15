# AuraCold Connect (SVCC-45)

> **Smart Vaccine Cold Chain Carrier Companion & Intelligence Platform**  
> Enforcing strict 2°C – 8°C cold-chain integrity across Phase Change Material (PCM) carriers in Andhra Pradesh with real government immunization benchmarks, offline PWA synchronization, and optional ESP32 telemetry integration.

---

## 📋 Table of Contents
1. [Overview](#-overview)
2. [The 3 Operational Roles](#-the-3-operational-roles)
3. [Real Government Data vs. Simulated Telemetry](#-real-government-data-vs-simulated-telemetry)
4. [Screenshots](#-screenshots)
5. [Tech Stack](#-tech-stack)
6. [Demo Logins (Demo-Only)](#-demo-logins-demo-only)
7. [Setup & Quick Start](#-setup--quick-start)
8. [ESP32 Hardware Simulation Demo](#-esp32-hardware-simulation-demo)
9. [Automated Verification & Testing (31/31 PASS)](#-automated-verification--testing-3131-pass)
10. [PWA & Offline Architecture](#-pwa--offline-architecture)
11. [Android Native App (Capacitor APK)](#-android-native-app-capacitor-apk)
12. [Honest Limitations](#-honest-limitations)

---

## 🌐 Overview

**AuraCold Connect (SVCC-45)** is a resilient digital companion for passive vaccine cold-chain carriers. In outreach vaccination sessions across rural districts, field workers face intermittent network coverage, fluctuating ambient temperatures, and strict cold-chain compliance demands.

AuraCold Connect bridges field reality with district command through:
- **Continuous Cold-Chain Monitoring**: Enforcing the 2°C – 8°C WHO safe-band for biologicals with real-time excursion detection and audit logs.
- **Offline-First PWA Architecture**: Reliable offline delivery logging and alert acknowledgements backed by IndexedDB and idempotent synchronization.
- **Evidence-Based Immunization Planning**: Real public health data from DLHS-IV, NITI Aayog, and MoSPI highlighting coverage gaps (100 - Full Immunization %) to prioritize underserved areas.
- **Full Bilingual Localization**: 100% feature and label parity in **English (`en`)** and **Telugu (`te`)**.

---

## 👥 The 3 Operational Roles

The platform provides dedicated interfaces and role-based access control (`requireRole` middleware) for three operational tiers:

### 1. Field Health Worker / ASHA (`/worker`)
- **Live Carrier Status**: Real-time internal temperature, battery life, and PCM cooling capacity with 5-second polling.
- **District Immunization Coverage Card**: District-level antigen coverage (Full, BCG, DPT3, Polio3, Measles) and calculated coverage gap (`100 - Full%`) sourced from DLHS-IV (2012-13).
- **Trip Lifecycle Management**: Dynamic trip initiation, live tracking with elapsed-time computed ETA, and trip conclusion with automated Min/Max/Avg temperature and excursion summaries.
- **Delivery Confirmation**: Priority areas dropdown sorted by coverage gap with manual fallback, and offline queueing with client-generated IDs (`DEL-OFF-*`).
- **Alert Acknowledgement**: Excursion warning tracking with local and offline acknowledgement capabilities.

### 2. PHC Head / Supervisor (`/head`)
- **Real-Time Fleet Command**: Live health status (Optimal, Warning, Critical) across all active carriers, sub-centers, and villages.
- **District Comparison Analytics**: Interactive Top 10 and Bottom 10 district comparison charts sorted by selected antigen indicator with AP state averages.
- **Guntur Spotlight**: Antigen coverage breakdown for Guntur district (62.8% Full, 97.4% BCG, 80.8% DPT3, 82.1% Polio3, 80.8% Measles).
- **Worker Performance Tracking**: ASHA delivery counts, on-time rates, and a DLHS-IV District Benchmark column comparing worker districts to state averages.
- **Incident Log & Export**: Excursion timeline with calculated durations, supervisor resolution tracking, and streaming real-data CSV report exports.

### 3. District Administrator (`/admin`)
- **System Dashboard**: Telemetry simulator control panel (start, stop, frequency, on-demand excursion injection) and live system vitals.
- **Government Datasets Metadata**: Verified record counts, publication years, and database sync timestamps backed by the `dataset_meta` table.
- **National & State Benchmarks**: NITI Aayog state-by-state comparisons (AP 49.6% vs All India 51.2%) and MoSPI 12-year multi-antigen trend curves (2000–2012).
- **Carrier Inventory & User Management**: Full SQLite CRUD operations for carriers, PCM cooling packs, route assignments, and worker accounts.
- **Fleet Analytics & Notifications**: Average trip duration computed from completed trips and excursion event feeds.

---

## 📊 Real Government Data vs. Simulated Telemetry

We maintain complete transparency regarding data provenance:

| Category | Source / Engine | Provenance Status | Description |
| :--- | :--- | :---: | :--- |
| **District Immunization Coverage** | **DLHS-IV (2012-13)** | **REAL** | District-level full immunization, BCG, DPT3, Polio3, Measles, and Vitamin A coverage for 14 Andhra Pradesh districts. |
| **State Immunization Coverage** | **NITI Aayog (2015-16)** | **REAL** | State-level full immunization benchmarks across 35 Indian states and union territories compared against the national average. |
| **National Multi-Year Trends** | **MoSPI (2000–2012)** | **REAL** | 12-year national coverage progress milestones from the Ministry of Statistics and Programme Implementation. |
| **Dataset Ingestion Metadata** | **SQLite (`dataset_meta`)** | **REAL** | Ingested record counts, publication years, source agencies, and database sync timestamps. |
| **Carrier Telemetry** | **Simulator / Optional ESP32** | **SIMULATED** | Carrier temperature drift (2°C–8°C), battery drain, and lid sensors are simulated in software. In hardware mode, the optional ESP32 streams to `/api/telemetry/ingest`. |

> [!NOTE]
> All screens display honest provenance badges:
> - Real dataset screens display `Source: DLHS-IV (2012-13)`, `Source: NITI Aayog (2015-16)`, or `Source: MoSPI (2000-2012)`.
> - Simulated telemetry displays `Simulated demo data` (amber) or `Live from carrier` (emerald) when streaming from hardware.

---

## 🖼️ Screenshots

Place mockups or captures in `/docs/screenshots/`:

| Worker Dashboard (DLHS-IV Card & Vitals) | Supervisor Fleet Command | Admin State Benchmark (NITI Aayog) |
| :---: | :---: | :---: |
| ![Worker Dashboard](docs/screenshots/worker_dashboard.png) | ![Supervisor Fleet](docs/screenshots/supervisor_fleet.png) | ![Admin Dashboard](docs/screenshots/admin_dashboard.png) |

| Telugu Full Localization | Offline Mode & Pending Sync Pill | Delivery Confirmation (Priority Areas) |
| :---: | :---: | :---: |
| ![Telugu UI](docs/screenshots/telugu_localization.png) | ![Offline PWA](docs/screenshots/offline_sync.png) | ![Delivery Confirmation](docs/screenshots/delivery_priority.png) |

---

## 🛠️ Tech Stack

- **Frontend**: React 19, Vite, React Router v7, Tailwind CSS, Lucide / Material Symbols.
- **PWA & Offline**: `vite-plugin-pwa` (injectManifest strategy with `src/sw.js`), Workbox, IndexedDB (`svcc_offline_db` client queue).
- **Backend**: Node.js, Express REST API, JSON Web Token (JWT) role-based authentication, CORS.
- **Database**: SQLite via `sql.js` (WebAssembly engine in `backend/data/svcc_database.sqlite`) with schema UNIQUE constraints.
- **Hardware Integration Layer**: Arduino C++ firmware (`/firmware/esp32_carrier`), Node.js hardware test transmitter (`fake_esp32.js`).
- **Localization**: Bilingual dictionary in `i18n.js` with 100% key parity across English (`en`) and Telugu (`te`).

---

## 🔐 Demo Logins (Demo-Only)

> [!IMPORTANT]
> These credentials are provided strictly for demonstration and evaluation purposes. In production, field workers authenticate via OTP gateway and administrative users use enterprise SSO.

| Role | Name | Identifier / Login Field | Passcode / OTP | Default Route |
| :--- | :--- | :--- | :--- | :--- |
| **Field Health Worker (ASHA)** | Amina J. | `9876543210` | `123456` | `/worker/dashboard` |
| **Field Health Worker (ASHA)** | Elena Jimenez | `9876543211` | `123456` | `/worker/dashboard` |
| **PHC Head / Supervisor** | Dr. Sarah Jenkins | `dr.sarah.j@dho-guntur.ap.gov.in` | `password123` | `/head/dashboard` |
| **District Administrator** | Marcus Vance | `marcus.vance@dmho-guntur.ap.gov.in` | `admin123` | `/admin/dashboard` |

---

## 🚀 Setup & Quick Start

### 1. Prerequisites
- **npm**: v9.0.0 or higher

### Node version
- Always use **Node 24 (use the version pinned in .nvmrc)** (matching `backend/.nvmrc` and `"engines": { "node": ">=24 <25" }` in `backend/package.json`).
- Note: `nvm-windows` does not read `.nvmrc`, so run `nvm use 24` manually (e.g. `nvm use 24.x.x`).
- Different terminals (Antigravity, VS Code, PowerShell) can resolve different Node binaries and trigger a `better-sqlite3` `NODE_MODULE_VERSION` mismatch (`ERR_DLOPEN_FAILED`).
- Always start the backend with `npm start` from one terminal (`cd backend && npm start`), which runs `scripts/check-native.js` automatically via `prestart`.

### 2. Installation
Clone the repository and install root and package dependencies:
```bash
# Clone repository
git clone https://github.com/your-org/auracold-connect.git
cd auracold-connect

# Install root dependencies
npm install

# Install backend dependencies
cd backend && npm install && cd ..

# Install frontend dependencies
cd frontend && npm install && cd ..
```

### 3. Database Seeding
Ingest real government datasets (DLHS-IV, NITI Aayog, MoSPI) and fleet tables into SQLite:
```bash
npm run seed:real
```

### 4. Running the Application
Start both the backend API and frontend Vite server concurrently:
```bash
npm run dev
```
- **Frontend App**: [http://localhost:5173](http://localhost:5173)
- **Backend API**: [http://localhost:3000](http://localhost:3000)

Alternatively, run in separate terminals:
```bash
# Terminal 1: Backend API & SQLite (better-sqlite3)
npm run backend

# Terminal 2: Frontend Vite Development Server
npm run frontend
```

---

## ESP32 Setup

AuraCold Connect ingests real-time sensor readings directly from an ESP32 over Wi-Fi (`POST /api/readings`) and stores them in SQLite (`better-sqlite3`) using `UNIQUE(device_id, boot_id, seq)` so duplicate packets are ignored cleanly.

### 1. API Configuration (`VITE_API_URL`)
Set your laptop's IP address once in `frontend/.env` (or `API_URL` in `frontend/src/core/apiConfig.js`):
```env
VITE_API_URL=http://localhost:3000
# Example for physical phone / ESP32 on local Wi-Fi:
# VITE_API_URL=http://172.16.33.26:3000
```

### 2. Backend Endpoints
- `POST /api/readings`: Accepts `{ "deviceId": string, "bootId": number, "seq": number, "tempC": number }` -> responds `{ "stored": true | false }`.
- `GET /api/readings/latest`: Returns the latest reading plus `connected: true` when the reading is under 20 seconds old, or `{ "connected": false }` otherwise.
- `GET /api/readings/history`: Returns the last 100 readings in chronological order.

### 3. Test with `curl`
Send a test reading to verify ingestion, deduplication, and live UI updates:
```bash
curl -X POST http://localhost:3000/api/readings -H "Content-Type: application/json" -d '{"deviceId":"SVCC-01","bootId":1,"seq":1,"tempC":4.5}'
```
- Sending the exact same `(deviceId, bootId, seq)` twice returns `{"stored":false}` and stores only one row in SQLite.
- If no new reading arrives within 20 seconds, `GET /api/readings/latest` returns `connected: false` and the UI switches to **ESP32 Offline** (`No data - device offline`).

---

## 🧪 Automated Verification & Testing (31/31 PASS)

The project includes an end-to-end automated verification script covering all 31 system features:

```bash
# Run the 31-test system verification suite
cd backend && node scripts/verify_system.js
```

### Test Coverage Highlights:
- **Real Data APIs**: DLHS-IV district data, NITI Aayog state comparisons, MoSPI national trends, and `dataset_meta` table integrity.
- **Role Guard Boundaries**: `403 Forbidden` checks ensuring Workers cannot reach Head or Admin endpoints.
- **Trip Lifecycle**: Trip initiation, dynamic ETA calculations, and summary calculations on completion.
- **Hardware Layer**: Authenticated ingestion (`POST /api/telemetry/ingest`), API key checks (401), and payload validation (400).
- **Offline & Idempotency**: Client ID deduplication (`duplicate: true` on re-transmit without duplicate database rows) and batch queue sync (`POST /api/worker/:workerId/sync`).

### Frontend Production Build
```bash
cd frontend && npm run build
```
Generates a production PWA bundle with 13 precached app shell entries (540 KiB) and zero build errors.

---

## 📱 PWA & Offline Architecture

AuraCold Connect is an installable Progressive Web App designed for resilient field operations:
1. **App Shell Pre-caching**: Manifest, SVG icons, and frontend bundles are cached locally.
2. **Stale-While-Revalidate GET Caching**: Cached district coverage, state comparisons, and carrier inventory allow dashboards to load instantly without a network connection.
3. **Persistent IndexedDB Queue (`svcc_offline_db`)**: Field deliveries and alert acknowledgements recorded offline are enqueued with client unique IDs (`DEL-OFF-*`, `ACK-OFF-*`).
4. **Automatic Re-synchronization**: When connectivity returns, the queue auto-transmits to `/api/worker/:workerId/sync`.
5. **UI Honesty**: When disconnected, live 5s indicators state `"Connect to refresh"` with explicit `"Last synced: <time>"` labels.

---

## 🤖 Android Native App (Capacitor APK)

AuraCold Connect is wrapped as a native Android application using Capacitor (`@capacitor/android`), providing a clean, installation-ready native APK without rewriting any of the core React features or telemetry streaming.

### Architecture Highlights
- **Native Shell & WebView**: Renders the React single-page app in a high-performance Android WebView locked to portrait mode, communicating on origin `http://localhost`.
- **Cleartext & LAN Connectivity**: Configured with `android:usesCleartextTraffic="true"` and network permissions (`INTERNET`, `ACCESS_NETWORK_STATE`) to seamlessly connect to the backend running on your laptop's local IP address (e.g., `http://172.16.33.26:5000` or `http://10.0.2.2:5000` on the Android emulator).
- **Service Worker Bypass**: In native mode, the PWA service worker is bypassed (`!Capacitor.isNativePlatform()`) to prevent stale cached JavaScript bundles, while preserving full IndexedDB offline queueing and localStorage caching.
- **Branded Native Identity**: Native adaptive launcher icons (navy `#0A1F44` background with teal/gold cold-chain snowflake emblem) and splash screens generated across all screen densities (`ldpi` through `xxxhdpi`).
- **Mobile-First Layout**: Calibrated for 360px–412px viewports with 44px+ touch targets, native safe-area insets (`env(safe-area-inset-top)` / `env(safe-area-inset-bottom)`), and sticky bottom navigation with Telugu script line-break safety (`break-telugu`).

### How to Build & Run the Debug APK

1. **Prerequisites**:
   - Android Studio (Ladybug / Koala or newer) installed at `C:\Program Files\Android\Android Studio`
   - Android SDK (API 34-36) at `%LOCALAPPDATA%\Android\Sdk`
   - Java JDK 17+ (or the Android Studio bundled JBR at `C:\Program Files\Android\Android Studio\jbr`)

2. **Configure Backend IP**:
   In `frontend/.env` (and `frontend/src/core/apiConfig.js`), ensure `VITE_API_URL` points to your backend host:
   ```env
   # For physical phone connected to same Wi-Fi:
   VITE_API_URL=http://172.16.33.26:3000

   # For Android Emulator:
   # VITE_API_URL=http://10.0.2.2:3000
   ```

3. **Build Frontend & Sync Native Assets**:
   ```bash
   cd frontend
   npm run cap:sync
   ```

4. **Assemble the Debug APK**:
   ```powershell
   # In PowerShell (using Android Studio's bundled JDK):
   cd frontend/android
   $env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
   ./gradlew assembleDebug
   ```

5. **Generated APK Location**:
   ```
   frontend/android/app/build/outputs/apk/debug/app-debug.apk
   ```

6. **Opening in Android Studio**:
   ```bash
   cd frontend
   npm run cap:open
   ```

---

## ⚠️ Honest Limitations

To maintain scientific and operational honesty:

1. **Hardware Implementation**:
   - The ESP32 hardware carrier was **not physically constructed**.
   - Firmware in `/firmware/esp32_carrier/` is an architectural reference implementation and is untested on physical silicon.
   - For evaluation, `backend/scripts/fake_esp32.js` acts as a software stand-in.

2. **Geographic Granularity**:
   - Government datasets provide data at the **district** (DLHS-IV) and **state** (NITI Aayog) level.
   - The platform does not fabricate false village-level household surveys or fictitious beneficiary censuses.

3. **Public Dataset Publication Years**:
   - **DLHS-IV**: 2012–2013 (District Level Household and Facility Survey).
   - **NITI Aayog**: 2015–2016 (State Health Index / NFHS-4 benchmarks).
   - **MoSPI**: 2000–2012 (Ministry of Statistics and Programme Implementation multi-year immunization statistics).
