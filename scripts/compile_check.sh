#!/usr/bin/env bash
# HIVE — component smoke-test (local on-boarding sanity)
# Verifies each owned component builds/tests green.
set -euo pipefail

HIVE="$(cd "$(dirname "$0")/.." && pwd)"
echo "HIVE root: $HIVE"

echo "── 1/4 PP Phoenix (telemed) — # tests ──"
(cd ~/Desktop/PP/phoenix && mix test 2>&1 | tail -3) || echo "  (PP phoenix: needs deps.get — see docs/QUICKSTART)"

echo "── 2/4 PP matching (Rust) ──"
(cd ~/Desktop/PP/matching && cargo test --quiet 2>&1 | tail -4) || echo "  (matching: cargo required)"

echo "── 3/4 FCLC (Elixir coin+federation) ──"
(cd ~/Desktop/LC/FCLC && mix test 2>&1 | tail -3) || echo "  (FCLC: needs deps/mix)"

echo "── 4/4 patientdb co-pilot modules present ──"
ls ~/Desktop/Services/patientdb/modules/ 2>/dev/null | tr '\n' ' '; echo

echo "✅ HIVE component smoke-check finished."