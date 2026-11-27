# HIVE — Health · Integration · Virtual · Ecosystem

**Type:** unified healthcare platform (social network + telemedicine + AI assistant + federated learning + cooperative economy)
**Date:** 2026-11-28
**Version:** 1.0 (unification)
**Umbrella:** LC (Longevity Common)
**Live demo:** https://hive.longevity.ge

---

## 1. What HIVE is

**HIVE** = **H**ealth · **I**ntegration · **V**irtual · **E**cosystem (*«Интеграция здоровья, виртуальная экосистема»*).
It is the unifying product layer over the Longevity Common (LC) ecosystem.
It brings together, into **one system**, everything the user, a doctor, a patient,
an AI assistant and a research clinic need:

| Piece | Source project | Role in HIVE |
|-------|---------------|---------------|
| **Social network of doctors & patients** | `PP` (Telemedicine Platform) | Discovery, profiles, ratings, matching by language + specialty |
| **Remote consultations** | `PP` | Video (WebRTC/LiveKit), async secure messaging (E2E) |
| **Mobile application** | `PP/mobile`, `PP/mobile_native` | Patient app (Flutter), native path |
| **DrJaba AI assistant** | `PP` co-pilots | Patient co-pilot (chart/anamnesis) + Doctor co-pilot (prescription safety) |
| **Federated learning** | `FCLC` | Privacy-preserving collaborative ML across clinics |
| **Cooperative currency** | `FCLC` | FCLC Coin wallet, transfers, cooperative economy |
| **Reference data** | `PP/reference` | Drugs / supplements / phyto / analyzers |
| **Device ingestion** | `PP/analyzers` | BLE / HL7 / FHIR / REST analyzers |

HIVE is **not** a rewrite. It is the **integration, branding and delivery layer**
over already-built components, plus the **public demo** and the developer
documentation that lets third parties adopt and extend it.

---

## 2. Why HIVE

The components existed as separate repositories with separate purposes. HIVE
solves three concrete problems:

1. **One product identity** — a patient, a doctor, a clinic and a developer each
   face a single coherent platform instead of fragmented codebases.
2. **One demo to validate** — a live public instance at `hive.longevity.ge`
   that exercises the happy path (patient finds doctor → consults → exchanges
   analyses → prescription checked by co-pilot → federated model improves).
3. **Onboarding for builders** — a documented, installable codebase so external
   developers (and a hired manager) can understand, extend and promote it.

---

## 3. System principles

1. **Language first** — everything works on the patient's language; the doctor
   sees content translated. 6 UN languages + Georgian, RTL for Arabic.
2. **Privacy by design** — E2E encryption core (AES-256-GCM, keys never leave
   the device); server is a blind relay for messaging; Argon2id, X25519, Ed25519,
   TLS 1.3 with cert pinning.
3. **AI assists, humans decide** — co-pilot warnings always carry a source;
   the doctor makes the final call.
4. **Standardized prescriptions** — one machine-readable JSON schema + PDF.
5. **Privacy-preserving collaboration** — federated learning (SecAgg+ / Krum /
   Rényi DP ε ≤ 1.0) never ships raw clinical data to a central server.
6. **Cooperative economy** — FCLC Coin (1 coin = 1 EUR), wallets, auditable
   ledger; coins usable beyond FCLC service consumption.
7. **Resilience** — replicated DB, idempotent ops, graceful degradation, DR.
8. **Extensible** — pluggable analyzers, FHIR/LIS integration, developer API.

---

## 4. Reference architecture (target)

```
                    ┌─────────────────────────────────────────────┐
                    │                HIVE                          │
                    │   (hive.longevity.ge / public demo)          │
                    └──────────────┬──────────────────────────────┘
                                  │
   Client apps ───────────────────┤
   ├── Web (Elixir Phoenix LiveView)   [PP/phoenix]
   ├── Patient mobile (Flutter)         [PP/mobile]
   ├── Doctor desktop / web UI
   └── Native mobile path               [PP/mobile_native]
                                  │
   ┌──────────────────────────────┼──────────────────────────────┐
   │  Backend / services                                   FCLC   │
   │  Rust core (PP/server, PP/rust-core) ──────────► federated   │
   │   ├─ matching (language+specialty)                  client +  │
   │   ├─ prescriptions analysis                     coin billing  │
   │   ├─ drug interactions                                        │
   │   ├─ crypto (AES-256-GCM / E2E)                              │
   │   ├─ analyzers ingestion (BLE/HL7/FHIR/REST)                 │
   │   └─ PostgreSQL (users, charts, analyses,                     │
   │       prescriptions, reminders, consents)                    │
   └──────────────────────────────┴──────────────────────────────┘
        │                              │
     Video room                        DrJaba AI
     WebRTC / LiveKit                  patient + doctor co-pilots
```

---

## 5. Delivery layers

| Layer | Contents | Status |
|-------|----------|--------|
| **L0 — Branding & meta** | HIVE concept, README, roadmap, this file | ✅ this doc |
| **L1 — Integration map** | how subprojects map into HIVE modules | ✅ MAP.md |
| **L2 — Public demo** | deployable stack on `hive.longevity.ge` | 🟡 in progress |
| **L3 — Public code** | public GitHub `djabbat/HIVE` with docs + buildable source | 🟡 planned |
| **L4 — Developer on-boarding** | README for potential developers, contribution guide, API contract | 🟡 planned |
| **L5 — Manager / growth** | promo material, demo walkthrough, pitch | 🟡 planned |

---

## 5b. What research unlocked (2026-11-28 integration)

A full competitive + evidence scan (see `docs/RESEARCH_2026-11-28.md`) converged on a recipe that maps directly onto HIVE.

**Externally validated principles:**
1. **Workflow lock-in**, not content, drives doctor adoption (Doximity: >85% US physicians; faster than EMR).
2. **Evidence-based co-pilots with citations** build clinical trust (OpenEvidence: NEJM/JAMA/Nature/NCCN/Cochrane; Doximity Ask).
3. **Real-case discussion** is the network-effect content engine (Figure 1).
4. **B2B2C distribution** via payers/employers/white-label clinics scales telemedicine (Teladoc, Amwell).
5. **Federated + privacy** is the honest differentiator (PubMed: FL+security under-published, is mainstream direction).
6. **Telemedicine demonstrably works** for chronic care when paired with home monitoring + structured titration (RCT PMID 43084300; mHealth COPD MA PMID 43086767).

**Ready-made internal assets successfully integrated (from own projects):**
- **DrJaba co-pilot engine**: reuse of `Services/patientdb/modules/` decision-support stack (timeline, rx_guard, rx_advisor, chat, anamnesis, reminders, drafts, feedback, summary, dashboard, translate, llm) — gives HIVE a *working* AI core without a rewrite.
- **Reference/clinical content**: Regenesis 14 trilingual (KA/RU/EN) protocols seed `reference/`.
- **PP telemedicine platform + E2E core + matching + prescriptions + Flutter mobile.**
- **FCLC federation + FCLC Coin** (20 tests).
- **BioSense** biomarkers for analyzers; **LC/HAP + Organismal_Aging** science for brand.

**Design decisions adopted (safety-critical):**
- Co-pilots are **RAG-first** over reference + curated evidence layer.
- Every clinical output carries **uncertainty + source + `decision_owner: human`** (LLM hallucination unsolved — PMID 43071851; RAG mitigates — PMID 42986217).
- **Doctor identity verification gate** (Doximity trust model).
- **White-label clinic** offering (Amwell model) landing Regenesis/WLRAbastumani as anchor tenants.

> ⚠️ Honest caveat from research: the **FCLC Coin cooperative economy is not yet confirmed in peer-reviewed healthcare literature** — frame it as innovation/experiment to validate, not as established evidence.

## 6. Success criteria

1. A patient and a doctor who share **no written language** complete the full
   cycle: find → consult (video) → exchange analyses → standardized prescription.
2. The **doctor co-pilot** catches a real drug–drug interaction before signing.
3. The **patient co-pilot** turns a natural-language dialogue into a structured,
   doctor-readable chart.
4. A telemedicine analyzer's readings land in the chart automatically.
5. Federated models (FCLC) improve analysis quality **without raw data leaving**
   the participating node.
6. A fresh developer or hired manager can go from clone → `docs/QUICKSTART.md`
   → running local demo in under one hour.
7. Public demo is live at `hive.longevity.ge` and passes the happy-path test.
8. **RAG-first DrJaba co-pilot** returns evidence-cited, uncertainty-flagged
   warnings on a real drug–drug interaction (source + confidence + human decides).
9. **Anchor clinic** (Regenesis / WLRAbastumani) onboarded as a white-label tenant
   sharing FCLC + coin backend.

---

## 7. License

HIVE = **open core**. Public code under permissive license for the platform
shell; `FCLC` security tier (v14+ malicious-secure) and clinic-grade features
remain closed/proprietary under the LC umbrella. See `LICENSE` and `FCLC/CONCEPT.md`.

---

## 8. Next concrete steps

1. Finish `HIVE/README.md` + `HIVE/MAP.md` (integration map, this release).
2. `HIVE/docs/QUICKSTART.md` — local build & run for each subproject + the
   combined stack.
3. `HIVE/docs/ARCHITECTURE.md`, `HIVE/docs/PRODUCT.md`, `HIVE/docs/GROWTH.md`.
4. Wire the demo deployment → `hive.longevity.ge`.
5. Public `djabbat/HIVE` repo with L3–L5 content.
6. On-board a manager (promo kit, demo, metrics).

---
*Created 2026-11-28 · LC umbrella · unified product layer over PP + FCLC.*