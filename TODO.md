# HIVE — TODO / roadmap

**Date:** 2026-11-28
**Legend:** L0–L5 delivery layers (CONCEPT.md §5).

## L0 — Branding & meta (2026-11-28)
- [x] Name + acronym: **HIVE = Health · Integration · Virtual · Ecosystem**.
- [x] CONCEPT.md (unification rationale + research integration).
- [x] README.md (orientation), MAP.md (integration map), DESIGN.md.
- [x] docs/: RESEARCH_2026-11-28, ARCHITECTURE, PRODUCT, API, GROWTH,
      QUICKSTART, CONTRIBUTING.
- [ ] `LICENSE` (per-component / open-core decisions).
- [ ] `_pi.md`, `PROMPTS.md`, `EVIDENCE.md`, `THEORY.md`, `OPEN_PROBLEMS.md`.

## L1 — Integration map
- [x] MAP.md mapping PP / FCLC / patientdb / Regenesis / BioSense → HIVE.
- [ ] Single **build orchestration** in `scripts/` (pull components, run tests).
- [ ] Combined Docker compose for the local stack (Postgres, Redis, MinIO,
      Rust, Phoenix, patientdb bridge, FCLC).

## L2 — Public demo (`hive.longevity.ge`)
- [ ] Deploy demo stack to the server (Cloudflare origin already resolved).
- [ ] Happy-path scenario automated test (ARCHITECTURE §2).
- [ ] Demo data: 1–2 verified doctors, a few patients, sample analyses.

## L3 — Public code (GitHub `djabbat/HIVE`)
- [ ] Create public `djabbat/HIVE` repo.
- [ ] Public README + docs (no private correspondence / GAKELY / reviews).
- [ ] License + contribution guide.

## L4 — Developer on-boarding
- [x] QUICKSTART.md drafted (locally verified partially).
- [ ] API.md finalised once bridges are wired.
- [ ] Co-pilot service bridge (patientdb Python ↔ Rust/Elixir) implemented.

## L5 — Manager / growth
- [x] GROWTH.md manager kit drafted.
- [ ] On-board the manager; first demo walkthrough.
- [ ] Evidence fact-sheet published (from RESEARCH PMIDs).
- [ ] Anchor clinic (Regenesis / WLRAbastumani) white-label onboarding.

## Cross-cutting
- [ ] DrJaba co-pilot **RAG-first** with uncertainty + sources (safety-critical).
- [ ] Doctor **identity verification** gate.
- [ ] **Case-discussion** social feature (Figure 1 model).
- [ ] Seed `reference/` from Regenesis 14 trilingual protocols.
- [ ] White-label tenant theming.
- [ ] FCLC v14 malicious-secure tier (GDPR Art 9) — from FCLC roadmap.

---
*Created 2026-11-28.*