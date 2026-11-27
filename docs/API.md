# HIVE — API Contract (for third-party developers)

**Date:** 2026-11-28
**Note:** endpoints are the target contract; some are built (PP/Phoenix), some
are integration points (marked). See `MAP.md` for status.

## Auth
- JWT; `Authorization: Bearer <token>`.
- Doctor identity verified before clinician privileges (verification gate).

## Matching
`GET /api/matching/search?lang=ka&spec=cardiology&lat=&lon=`
→ doctors by language + specialty (+ distance). **Built** (Rust, 6 tests).

## Consultations
`POST /api/consultations/book` → create consult. **Integration point.**
`GET /api/consultations/{id}/room` → video room JWT (patient + doctor).
**Integration point** (WebRTC/LiveKit).

## Analyses
`POST /api/analyses/upload` (multipart PDF/OCR) → structured analyses to chart.
**Integration point.**

## Prescriptions
`POST /api/prescriptions/draft` (JSON schema)
`POST /api/copilot/doctor/check` → response:
```json
{
  "recommendation": "…",
  "risk_level": "caution",
  "sources": ["ref-001: …"],
  "confidence": 0.87,
  "is_uncertain": false,
  "decision_owner": "human"
}
```
`POST /api/prescriptions/sign` → standardised JSON + PDF.
**Prescription core built** (Phoenix); **co-pilot = integration point** (patientdb).

## Federation & economy (FCLC)
`POST /api/fclc/contribute` — anonymized federated contribution.
`POST /api/coin/wallet`, `.transfer`, `.purchase` — FCLC Coin ops.
Core logic (coin/wallet/pricing) implemented in Elixir (20 tests); production
HTTP mediation is pending.

## Co-pilot engine fields (mandatory)
Every DrJaba output must carry: recommendation, risk_level, sources[],
confidence, is_uncertain, decision_owner = "human".

---
*Created 2026-11-28.*