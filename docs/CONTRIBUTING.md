# HIVE — Contributing guide

**Date:** 2026-11-28

## How to contribute

1. **Read first:** `README.md` → `docs/QUICKSTART.md` → `docs/ARCHITECTURE.md`.
2. Pick an open area from `TODO.md`.
3. Convention: AI assists / humans decide; every clinical output keeps sources +
   confidence + `decision_owner:"human"` (see `API.md`).
4. Each component owns its repo (PP, FCLC, patientdb). HIVE aggregates code
   from them. Contributions typically land in the owning repo, then the build
   tooling pulls them in.

## Areas open to contribution

- **Co-pilot evidence layer** — RAG over curated published sources + clinical
  references. Safety-critical.
- **Multilingual** — health-related strings across 6 UN + Georgian + Arabic RTL.
- **Analyzers** — new BLE / HL7 / FHIR / REST device adapters.
- **Federated models** — FCLC secure aggregation experiments.
- **Case-discussion social feature** (see GROWTH/PRODUCT).
- **White-label tenant theming** — clinic-branded front.

## Quality bar

- Tests green in the owning component (PP Phoenix 46, FCLC 20, matching 6).
- No unverified claims: add sources and strength tags in docs.
- **Aletheia rule:** say "not verified" honestly; never fabricate references.

---
*Created 2026-11-28.*