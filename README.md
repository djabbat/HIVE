# HIVE — Health · Integration · Virtual · Ecosystem

> **One platform** for patients, doctors, an AI assistant, federated learning and
> a cooperative economy — unified over the Longevity Common (LC) ecosystem.
>
> Live demo: **https://hive.longevity.ge**

![status](https://img.shields.io/badge/status-beta-green)
![language](https://img.shields.io/badge/frontend-Elixir%20Phoenix%20Rust%20Flutter-blue)
![license](https://img.shields.io/badge/license-Open%20Core-lightgrey)

---

## What is HIVE?

HIVE connects the people and machines in a healthcare ecosystem into **one
system**:

- 🩺 **Doctors** build a profile, get rated transparently, run video
  consultations and issue standardized prescriptions checked by an AI co-pilot.
- 🧑‍⚕️ **Patients** find a doctor who speaks **their language**, consult
  remotely, exchange lab results and get a structured medical chart — helped by
  a patient co-pilot.
- 🤖 **DrJaba, the AI assistant**, has two roles: it drafts the patient's
  medical chart from plain dialogue, and it checks every prescription for
  drug–drug interactions, age/sex fit, contraindications and dosage.
- 🏥 **Clinics** participate in **federated learning** (FCLC) to improve models
  together without exposing raw patient data.
- 🪙 A **cooperative currency** (FCLC Coin, 1 coin ≈ 1 EUR) powers the economy.

Everything is **multilingual** (6 UN languages + Georgian, RTL for Arabic),
**secure by design** (end-to-end encryption), **privacy-preserving by
construction** (federated learning) and **open for extension** (pluggable
analyzers, FHIR/LIS, developer API).

---

## Repository layout

HIVE is a **product layer** over already-built components. This repo is the
integration, documentation and delivery home.

```
HIVE/
├── CONCEPT.md          ← what HIVE is and why (unification rationale)
├── README.md           ← this file (quick orientation)
├── DESIGN.md           ← technical architecture & decisions
├── PARAMETERS.md       ← cross-system parameters, ports, constants
├── MAP.md              ← how subprojects map into HIVE modules
├── TODO.md             ← roadmap (L0–L5 delivery layers)
├── STATE.md            ← current status
├── MEMORY.md           ← decision history
├── docs/
│   ├── QUICKSTART.md        ← build & run locally (dev on-boarding)
│   ├── ARCHITECTURE.md      ← deep technical design
│   ├── PRODUCT.md           ← product, features, positioning
│   ├── API.md               ← API contract for third-party developers
│   └── GROWTH.md            ← manager / promotion / metrics kit
├── scripts/            ← build, deploy, demo helpers
└── src/                ← shared integration source
```

The individual components live in their own repositories and are pulled by
build tooling (see `scripts/` and `MAP.md` for remotes).

### 📱 Mobile application (Flutter)

- **Public code:** https://github.com/djabbat/HIVE-mobile
- Patient-side app: registration, E2E secure messaging, appointments,
  prescriptions, lab tests. Built with Flutter for Android + iOS.

## Public repositories

| Repo | Contents | Visibility |
|------|----------|-----------|
| `github.com/djabbat/HIVE` | platform product layer + docs | public |
| `github.com/djabbat/HIVE-mobile` | Flutter patient app | public |
| `github.com/djabbat/PP` | backend services (Elixir + Rust core) | private |
| `github.com/djabbat/LC` / `LC-public` | Longevity Common umbrella | mixed |

---

## Module map (short)

| Module | Source | Stack |
|--------|--------|-------|
| Social network / matching | `PP` | Rust + Phoenix |
| Video consultations | `PP/video` + `PP/phoenix` | WebRTC / LiveKit |
| Patient mobile app | `PP/mobile` | Flutter (Dart) |
| DrJaba co-pilots | `PP/copilot/{patient,doctor}` | Rust + LLM |
| E2E secure messaging | `PP/rust-core` | Rust (AES-256-GCM…) |
| Reference DB | `PP/reference` | PostgreSQL |
| Analyzers | `PP/analyzers` | BLE / HL7 / FHIR / REST |
| Standardized prescriptions | `PP/prescriptions` | JSON + PDF |
| Federated learning | `LC/FCLC` | Elixir / Phoenix |
| FCLC Coin | `LC/FCLC/lib/fclc/billing` | Elixir |

---

## Quick start

For a full local build & run of each component and the combined demo stack,
see **`docs/QUICKSTART.md`**.

Current bare minimum to see the platform:

```bash
# Telemedicine web UI (already ported)
cd PP/phoenix
mix deps.get && mix ecto.setup && mix phx.server
# → http://localhost:4000  (app: telemed;  46 tests green)

# FCLC federated + coin billing core
cd LC/FCLC
mix test        # 20 tests PASS
```

> Full combined stack on HIVE, plus the live demo on `hive.longevity.ge`,
> is the current deliverable (see TODO.md — L2/L3).

---

## Status

| Date | Milestone |
|------|-----------|
| 2026-11-28 | HIVE created as unified product layer over PP + FCLC |

See `STATE.md` and `TODO.md` for details and the delivery roadmap.

---

## For contributors & potential developers

HIVE is **open core**: the platform shell is open so third parties can adopt,
extend and build on it. Clinic-grade / GDPR Art. 9 (FCLC v14 malicious-secure)
features stay closed.

- Start with `docs/QUICKSTART.md` then `docs/ARCHITECTURE.md`.
- API contract for integrations: `docs/API.md`.
- Product & positioning for promoters: `docs/PRODUCT.md`.
- Manager & growth kit: `docs/GROWTH.md`.
- Contribution guide: `docs/CONTRIBUTING.md`.

---

## License

Open Core — see `LICENSE`. Pending an explicit licence commit per component.

---

## Contact / management

A dedicated manager is being on-boarded to drive adoption and growth of HIVE.
See `docs/GROWTH.md` for the promo kit, demo walkthrough, and metrics.