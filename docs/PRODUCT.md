# HIVE — Product

**Date:** 2026-11-28

## Positioning

HIVE is a **multilingual, privacy-preserving healthcare ecosystem** that connects
patients, doctors, clinics, an AI assistant and federated learning into **one
cooperative network** — with a transparent digital-currency economy (FCLC Coin).

| | Competitors (single-purpose) | **HIVE (unified)** |
|---|---|---|
| Social network of doctors | Doximity (US only, EN) | ✅ + multilingual + patients |
| Remote consultations | Teladoc, Amwell (US/EU) | ✅ + federation + coins |
| Case discussion / education | Figure 1 | ✅ planned |
| Evidence-based AI co-pilot | OpenEvidence, Doximity Ask (EN) | ✅ + RAG + multilingual |
| Privacy-preserving ML | research-only | ✅ FCLC |
| Cooperative economy | none | ✅ FCLC Coin |
| Clinic white-label | Amwell | ✅ |

## Core audience & value proposition

1. **Patient** — find a doctor who speaks my language, consult remotely, get a
   machine-checked prescription and a clear structured chart (patient co-pilot
   fills it for me).
2. **Doctor** — attract patients across languages, collaborate with peers, let an
   AI assistant check every prescription (safety), get transparently rated.
3. **Clinic** — white-label telehealth, contribute to / benefit from federated
   models, earn / spend FCLC Coin.
4. **Developer** — open core, documented components, clean API (docs/API.md).

## Feature set

**Social network**
- Doctor profiles, specialties, languages, transparent 6-factor rating.
- Identity verification gate (Doximity trust model).
- Matching: language + specialty (Rust, done).
- [planned] Anonymized real-case discussion + education (Figure 1 model).

**Telemedicine**
- Video consultations (WebRTC / LiveKit).
- Secure E2E messaging (AES-256-GCM, blind relay).
- Lab results exchange (PDF/OCR → structured).
- Standardized prescriptions (machine-readable JSON + PDF + signing).

**DrJaba AI assistant**
- Patient co-pilot: dialogue → structured chart / anamnesis / history.
- Doctor co-pilot: drug–drug interactions, age/sex fit, contraindications,
  dosage; RAG evidence + uncertainty + sources; human decides.

**Federation & economy**
- FCLC federated learning (SecAgg+ / Krum / Rényi DP ≤ 1.0).
- FCLC Coin wallet: 1 coin ≈ 1 EUR, auditable ledger, transfers, cooperative
  support, ecosystem services.

**Devices & reference**
- Pluggable analyzers (BLE / HL7 / FHIR / REST).
- Reference DB: drugs / supplements / phyto — seeded from Regenesis 14
  trilingual protocols.

## Adoption roadmap narrative (for pitch)

1. Seed with **one real clinic** (Regenesis / WLRAbastumani) as anchor tenant.
2. Grow doctor network with **case-discussion + identity verification** →
   daily workflow lock-in.
3. Prove **chronic-disease remote management** with real outcomes (HTN RCT,
   COPD mHealth evidence) to attract insurer/employer B2B2C channel.
4. Differentiate with **privacy (E2E + federated)** and **cooperative economy**.

---
*Created 2026-11-28.*