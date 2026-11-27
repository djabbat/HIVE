# HIVE — Quick Start (developer on-boarding)

**Date:** 2026-11-28
**Goal:** get each component running locally, then assemble the demo.
**Expected time:** under ~1 hour for the platform shell + co-pilot bridge.

---

## 0. Prerequisites

- Elixir + Erlang (Phoenix), Rust (cargo), Node (optional), PostgreSQL,
  Python 3.10+ (co-pilot engine), Flutter (optional — mobile).
- Docker (for the full compose stack later).

## 1. Telemedicine web UI (PP / Phoenix)

Already ported. App name `telemed`; 46 tests green.

```bash
cd ~/Desktop/PP/phoenix
mix deps.get && mix ecto.setup && mix phx.server
# → http://localhost:4000
# routes: /portal (patient), /doctors (search), /admin, /prescriptions, /reference
```

## 2. Rust services (matching, crypto)

```bash
cd ~/Desktop/PP/server      # foundation services (Actix-web)
cargo build
cd ~/Desktop/PP/rust-core   # crypto + shared types (retained)
cargo test
```

Matching lib with tests:
```bash
cd ~/Desktop/PP/matching
cargo test     # 6 tests
```

## 3. FCLC — federated learning + coin core (Elixir)

```bash
cd ~/Desktop/LC/FCLC
mix test       # 20 tests PASS (coin billing, wallets, pricing)
```

## 4. DrJaba co-pilot engine (patientdb modules, Python)

The decision-support modules live in the Services repo:

```bash
ls ~/Desktop/Services/patientdb/modules/
# timeline.py  rx_guard.py  rx_advisor.py  chat.py  anamnesis.py
# reminders.py drafts.py  feedback.py  summary.py  dashboard.py
# translate.py llm.py   suggester.py
```

Run the LLM wrapper locally (Ollama) to test conversation intelligence:
```bash
# ensure Ollama is running with a local model (text + vision + language detect)
python3 ~/Desktop/Services/patientdb/modules/llm.py --health
```

To integrate into the Rust/Elixir core, expose these modules behind the
service bridge described in `ARCHITECTURE.md` (§3) — the Python engine runs as
a sidecar reachable over HTTP/gRPC.

## 5. Seed reference content from Regenesis

```bash
ls ~/Desktop/NGO/GLA/projects/clinic_concept/Regenesis/Materials/Recepturae/
# 14 trilingual (KA/RU/EN) clinical protocol files
```

These seed your `reference/` DB tables (drugs / supplements / phyto) and patient
education content.

## 6. Assemble the combined local demo

Order:
1. Start PostgreSQL, Redis, MinIO (or use Docker compose — see `scripts/`).
2. Start Rust services (`server`, `matching`).
3. Start the Python co-pilot bridge (`patientdb` service).
4. Start Phoenix (`telemed`) with env pointing at the services.
5. Start FCLC (coin/federation) — optional locally.
6. Open `http://localhost:4000` → run the happy-path scenario
   (ARCHITECTURE.md §2).

## 7. Run the demo happy-path test

- Patient language=ka → search cardiology → book video room.
- Upload lab PDF → OCR → structured (Phoenix /analyses).
- Draft prescription → co-pilot `/api/copilot/doctor/check` returns warnings
  with sources → doctor signs → standardized JSON + PDF.

## Common issues

- Phoenix DB config → edit `config/dev.exs` credentials.
- Co-pilot bridge not replying → ensure `llm.py` Ollama is up; engine logs in
  patientdb service.
- Ports in use → see `PARAMETERS.md` (Ze :4000/4001, BioSense :4501/4502,
  FCLC :4002, Social server :4600, Social realtime :4500).

---
*Created 2026-11-28.*