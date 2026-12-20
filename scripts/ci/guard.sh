#!/usr/bin/env bash
set -euo pipefail

echo "=== Public Benchmark Gate (guard.sh) ==="

if [ -d ".github/workflows" ]; then
  echo "FAIL: .github/workflows/ is forbidden (Zero Cloud CI rule)."
  exit 1
fi

for forbidden in .harness internal proprietary; do
  if [ -d "$forbidden" ]; then
    echo "FAIL: Forbidden directory $forbidden in public repo."
    exit 1
  fi
done

if command -v cargo >/dev/null 2>&1; then
  (cd benchmarks/rust-kani-policies && cargo test --quiet)
  echo "PASS: rust-kani-policies cargo test"
fi

echo "GUARD PASS"
