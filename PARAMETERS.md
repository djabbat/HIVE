# HIVE — PARAMETERS

**Date:** 2026-11-28

## §1. Identity
- Name: HIVE = **Health · Integration · Virtual · Ecosystem**.
- Domain: `https://hive.longevity.ge` (Cloudflare).
- Umbrella: LC (Longevity Common).

## §2. Economy (FCLC Coin)
| Parameter | Value |
|-----------|-------|
| Fixed rate | 1 FCLC Coin ≈ 1 EUR |
| Service consumption | price deducted from wallet (never burns) |
| Purchase | allowed without service intent (cooperative support/ecosystem) |
| Use scope | FCLC services, cooperative support, transfers, ecosystem |
| Ledger | auditable (FCLC v15, 20 tests PASS) |

## §3. Federated learning (FCLC)
| Parameter | Value |
|-----------|-------|
| Aggregation | SecAgg+ (Bonawitz 2017 + Shamir secret sharing), Krum |
| Byzantine tolerance | ≤ 25% malicious |
| Privacy | Rényi DP ε ≤ 1.0 / round; k-anonymity k ≥ 7 |
| Contribution | Federated Shapley value (Wang 2020) |
| Encryption | AES-256-GCM, X25519 + ChaCha20, TLS 1.3 |
| Current / target | 🟢 v13.4 semi-honest → 🟡 v14 malicious-secure (GDPR Art 9) |

## §4. Co-pilot safety contract (mandatory)
| Field | Rule |
|-------|------|
| recommendation | text (doctor + patient language) |
| risk_level | info / caution / warning / critical |
| sources[] | reference IDs / evidence layer entries |
| confidence | 0..1 |
| is_uncertain | boolean (uncertainty quantified — PMID 43071851) |
| decision_owner | always `human` |

## §5. Ports (from LC PARAMETERS v7.0)
| Service | Port |
|---------|------|
| Ze Phoenix / backend | :4000 / :4001 |
| BioSense Phoenix / backend | :4501 / :4502 |
| FCLC | :4002 |
| AIM Phoenix / Hive Queen | :4040 / :8090 |
| Social server / realtime | :4600 / :4500 |

## §6. Multilingual scope
- 6 UN languages + Georgian + Arabic (RTL).
- Patient-facing languages; doctor sees translated content.

## §7. Reference content (seed)
- Regenesis: 14 trilingual protocols (KA/RU/EN) → `reference/` seed.
- WLRAbastumani Recepturae → lifestyle/wellness content.

---
*Created 2026-11-28.*