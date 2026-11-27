# HIVE — MEMORY (decision history)

**Date:** 2026-11-28

## Decisions

| Date | Decision | Rationale |
|------|----------|-----------|
| 2026-11-28 | Name + acronym **HIVE = Health · Integration · Virtual · Ecosystem** | Jaba's chosen expansion ("Интеграция здоровья, виртуальная экосистема"); meaningful + memorable for a healthcare ecosystem. |
| 2026-11-28 | HIVE is a **product layer**, not a rewrite | Components already exist (PP, FCLC); fragmentation of repos/products was the problem, so integration + branding + delivery is the fix. |
| 2026-11-28 | Place HIVE in **LC**; subprojects map in as modules | User: "POMEST V LC — ostatnie proekty kak podproekty". |
| 2026-11-28 | **Reuse patientdb decision-support modules** as DrJaba co-pilot core | Saves a rewrite; modules already cover timeline/rx/chat/anamnesis/reminders. |
| 2026-11-28 | Co-pilots **RAG-first with uncertainty + sources; human decides** | PMID 43071851 (hallucinations unsolved) + PMID 42986217 (RAG mitigates) + Aletheia rule. |
| 2026-11-28 | **White-label clinics** + **identity verification** + **case discussion** | Amwell / Doximity / Figure 1 models from research. |
| 2026-11-28 | Public code → `djabbat/HIVE` (open core), private stays in LC/Services | Existing publish rule; horizon of what is public (no GAKELY/reviews). |

## Lessons
- Analogy is not proof: Doximity/Teladoc patterns are **moderate-strength** how
  signals; telemedicine efficacy claims are **strongly** evidence-backed
  (RCT/meta-analyses) and safe to put in marketing.
- The **cooperative coin economy is unverified** in health literature — must be
  framed as novel experiment, never as established fact.
- LLM clinical use: safety (uncertainty + RAG + human-in-loop) is the
  **barrier to entry**, not a feature; build it first.

---
*Created 2026-11-28.*