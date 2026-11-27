# HIVE — MAP (integration map)

**Date:** 2026-11-28

## How the source subprojects map into HIVE modules

| HIVE module | Source repo / path | Tech | Status |
|-------------|--------------------|------|--------|
| **Social network** (profiles, ratings, discovery) | `PP/` (Telemedicine Platform) | Rust + Phoenix | 🟡 integration |
| **Matching by language + specialty** | `PP/matching/` | Rust lib (6 tests) | ✅ done |
| **Video consultations** | `PP/video/` (planned), `PP/phoenix` room UI | WebRTC / LiveKit | 🟡 |
| **Patient mobile app** | `PP/mobile/` (Flutter) | Flutter (Dart) | 🟡 concept |
| **Native mobile path** | `PP/mobile_native/` | — | 🟡 |
| **DrJaba patient co-pilot** | `PP/copilot/patient/` | Rust + LLM | 🟡 |
| **DrJaba doctor co-pilot** | `PP/copilot/doctor/` | Rust + LLM | 🟡 |
| **Secure messaging (E2E core)** | `PP/rust-core/` | Rust: AES-256-GCM, Argon2id, X25519, Ed25519 | ✅ done |
| **Server core** | `PP/server/` | Rust Actix-web | 🟡 |
| **Web UI** | `PP/phoenix/` (app `telemed`) | Elixir Phoenix LiveView | ✅ ported |
| **Reference DB (drugs/supps/phyto)** | `PP/reference/` | PostgreSQL + registries | ⬜ planned |
| **Analyzers (devices)** | `PP/analyzers/` | BLE / HL7 / FHIR / REST | ⬜ planned |
| **Standardized prescriptions** | `PP/prescriptions/` | JSON schema + PDF | 🟡 |
| **Federated learning (FCLC)** | `LC/FCLC/` | Elixir (Phoenix) | 🟢 v13.4 PASS |
| **FCLC Coin (economy)** | `LC/FCLC/lib/fclc/billing/` | Elixir (20 tests PASS) | 🟢 v15 |
| **Research agent swarm** | `LC/ai/hive_queen.py` | Python | ✅ |

## Status legend
- ✅ done / retained
- 🟢 deployed & passing in production tier
- 🟡 ported / in progress / integration point
- ⬜ planned (ТЗ stage)

## Active subprojects reference

| Subproject | Path (source of truth) | Remote |
|-----------|------------------------|--------|
| PP (Telemedicine Platform) | `~/Desktop/PP` | `git@github.com:djabbat/PP.git` |
| FCLC | `~/Desktop/LC/FCLC` | inside `LC` (`git@github.com:djabbat/LC.git`) |
| LC (umbrella) | `~/Desktop/LC` | `djabbat/LC`, public `djabbat/LC-public` |

## Deployment & ops

| Item | Value |
|------|-------|
| Live site | `https://hive.longevity.ge` |
| DNS | Cloudflare (resolves to Cloudflare proxied origin) |
| Existing prod web root | `/var/www/` (drjaba.com) |
| nginx | sites-enabled: `drjaba.com` |
| Ports (LC) | Ze :4000/4001, BioSense :4501/4502, FCLC :4002, AIM :4040, Hive Queen :8090, Social server :4600, Social realtime :4500 |

## Build / publish pipeline

- Private source of truth: `~/Desktop/LC/HIVE` (inside LC private repo).
- Public developer-facing repo: **`github.com/djabbat/HIVE`** (L3–L5 content,
  no private correspondence / GAKELY / review data).
- Demo: deployed static + service stack → `hive.longevity.ge`.

---
*Created 2026-11-28.*

<!-- DEEP-AUDIT-STRUCT -->
## Автоструктура (deep-audit 2026-11-28)

```
HIVE/
├── docs/
├── scripts/
├── src/
```
<!-- /DEEP-AUDIT-STRUCT -->
