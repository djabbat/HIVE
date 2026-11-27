# HIVE — Architecture (developer deep-dive)

**Date:** 2026-11-28
**Audience:** potential developers on-boarding to HIVE.

## 1. Monorepo-shaped integration, component repos as sources

HIVE is the **integration + delivery layer**. The build tooling pulls components
from their own repos (see `MAP.md` remotes) and assembles the platform:

```
HIVE build flow
  git override / symlink / container compose
    ├── PP  → web UI + Rust services + mobile
    ├── FCLC → federation + coin
    └── patientdb → DrJaba co-pilot engine
```

For contributors, the fastest path is per-component (see QUICKSTART).

## 2. Request lifecycle (happy path)

```
Patient (Phoenix) ── language ka ──► /api/matching/search?lang=ka&spec=cardio
   → choose doctor → POST /api/consultations/book
Video room (LiveKit) → GET /api/consultations/{id}/room  (JWT, patient+doctor)
Analyses          → POST /api/analyses/upload  (PDF/OCR → structured)
Prescription draft→ POST /api/prescriptions/draft
Doctor co-pilot   → POST /api/copilot/doctor/check → {warnings[], alternatives[]}
                 └ RAG over reference DB + evidence layer, uncertainty + sources
Prescription sign → POST /api/prescriptions/sign → standardized JSON + PDF
FCLC (optional)   → POST /api/fclc/contribute  (anonymized contribution)
```

## 3. DrJaba co-pilot service bridge

The `patientdb` module stack is Python. To integrate with the Rust/Elixir core
without a rewrite, use a thin service bridge:

```
Phoenix (UI) ← gRPC/REST → Rust core ← IPC/HTTP → patientdb service (Python)
                                                   │  timeline, rx_guard,
                                                   │  chat, anamnesis, ...
                                                   │  llm.py (local Ollama)
```

**Contract fields on co-pilot responses (mandatory):**
- `recommendation` (text, doctor's language + patient's language)
- `risk_level` (info / caution / warning / critical)
- `sources[]` (reference IDs, evidence layer entries)
- `confidence` (0..1) + `is_uncertain` flag
- `decision_owner` = `human`

## 4. Multi-tenancy / white-label

- Clinic tenant = isolation + its own branding + own model contribution policy.
- Shared: FCLC federated substrate + coin economy ledger.
- Tenant config in PostgreSQL; assets (logo, theme) per tenant.

## 5. Observability, resilience

- Replicated PostgreSQL, idempotent ops, graceful degradation, DR (ТЗ §5.4).
- Health endpoints per service; structured logs.
- Alert-fatigue control built into red-flag dashboard (`dashboard.py`).

---
*Created 2026-11-28.*