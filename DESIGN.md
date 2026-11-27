# HIVE — Design

**Date:** 2026-11-28
**Purpose:** technical architecture & decisions for the unified HIVE platform.

## 1. Layered architecture

```
┌────────────────────────────────────────────────────────────────┐
│                      CLIENT LAYER                               │
│  Web (Elixir Phoenix LiveView)  · Patient mobile (Flutter)      │
│  Doctor web/desktop UI          · Native mobile path            │
└───────────────────────────────┬────────────────────────────────┘
                                │ gRPC / REST (contract) + WebRTC
┌───────────────────────────────┼────────────────────────────────┐
│                      SERVICE LAYER (Rust core, PP)              │
│  matching (lang+specialty)  prescriptions  drug interactions     │
│  crypto (AES-256-GCM E2E)   analyzers ingestion (BLE/HL7/FHIR)  │
│  references gateway         billing overlay                     │
└───────────────┬───────────────────────────────┬────────────────┘
                │                               │
┌───────────────▼──────────────┐  ┌─────────────▼───────────────┐
│      DRJABA CO-PILOTS         │  │        FCLC (federated)      │
│  patient co-pilot (RAG)       │  │  federated learning client   │
│    patientdb timeline +       │  │  + FCLC Coin billing/wallet  │
│    anamnesis + chat           │  │  (Elixir, 20 tests)          │
│  doctor co-pilot (RAG)        │  │                              │
│    rx_guard + rx_advisor +    │  └─────────────▲────────────────┘
│    drug reference             │                │
└───────────────┬──────────────┘                │ federated clients
                │                               │ (clinics — white labels)
┌───────────────▼───────────────────────────────▼────────────────┐
│                    DATA LAYER                                   │
│  PostgreSQL (users, charts, analyses, prescriptions,            │
│   reminders, consents, reference DB)                            │
│  Redis/queues (cache, jobs, video signaling)                    │
│  MinIO/S3 (files, records, consultations)                       │
└─────────────────────────────────────────────────────────────────┘
```

## 2. DrJaba co-pilots — RAG-first design (evidence-based)

Leverages `Services/patientdb/` decision-support modules (audited 2026-11-28).
Map to HIVE modules:

| HIVE co-pilot module | patientdb asset | Role |
|----------------------|-----------------|------|
| Timeline / longitudinal | `timeline.py` | plot change over time, flag progression |
| Suggestions | `suggester.py` | advisory next steps (always non-autonomous) |
| Prescription safety | `rx_guard.py` + `rx_advisor.py` | interactions, dose, contraindications |
| Conversation AI | `chat.py` + `translate.py` | WhatsApp-style intake, multilingual red flags |
| Chart builder | `anamnesis.py` | structured history from dialogue |
| Follow-ups | `reminders.py` | scheduler / due reminders |
| Reply drafts | `drafts.py` | patient-language replies |
| Red-flag dashboard | `dashboard.py` | prioritised, anti-alert-fatigue |
| Learning | `feedback.py` | accept/reject/amend from doctor |
| Summaries | `summary.py` | doctor / patient-facing export |
| LLM wrapper | `llm.py` | local Ollama inference + vision + language detect |

**Rules (safety-critical):**
- **RAG over reference DB + curated evidence layer** (see RESEARCH B2).
- **Uncertainty + source citation + "I don't know"** on every output (Aletheia
  rule; PMID 43071851 mandates uncertainty handling).
- **AI assists, humans decide.** Warnings never self-execute.

## 3. Security model

Retained E2E core (`PP/rust-core`):
- AES-256-GCM keys generated on device, never leave it.
- Server = blind relay for messaging; no plaintext stored.
- Argon2id (passwords), X25519 (key exchange), Ed25519 (signing).
- TLS 1.3 with certificate pinning.
- FCLC v14 (malicious-secure) required before real clinical data (GDPR Art 9).

## 4. Distribution / deployment

- **Public demo:** `https://hive.longevity.ge` (Cloudflare proxied origin).
- **White-label B2B:** clinics (Regenesis, WLRAbastumani, hospitals) get branded
  telehealth front while sharing FCLC + coin backend (Amwell model).
- Static + service stack on existing infra (nginx, /var/www).

## 5. Technology summary

| Concern | Choice |
|---------|--------|
| Web UI | Elixir Phoenix LiveView (`PP/phoenix`, app `telemed`) |
| Computation/integrity | Rust core (`PP/rust-core`, `PP/server`) |
| Mobile | Flutter (`PP/mobile`) |
| Video | WebRTC / LiveKit |
| Federation + economy | Elixir (`LC/FCLC`) |
| Co-pilot engine | Python modules (`Services/patientdb`) via service bridge |
| Data | PostgreSQL / Redis / MinIO |
| Reference content | seed from Regenesis 14 trilingual protocols |

---
*Created 2026-11-28.*