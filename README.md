# Formal Verification Benchmarks (PUBLIC)

Sanitized, reproducible benchmarks for **Rust + Kani** and **Dafny (`--target:java`)** formal verification, plus an isolated offline research comparison with **Rattle (AnTT)**.

```mermaid
flowchart LR
  Spec["Formal Spec (Dafny / Kani)"] --> Verifier["Local Verifier (dafny / cargo kani)"]
  Verifier -->|PASS| Artifact["Production Target (WASM / JVM)"]
  Verifier -->|Counterexample| Repair["Offline Repair Loop"]
```

## Benchmarks
- `benchmarks/dafny-state-machines/`: State-machine acyclicity & terminal absorption.
- `benchmarks/rust-kani-policies/`: Zero-panic integer-cap policy proofs.
- `benchmarks/rattle-research/`: Isolated x86-64 Linux research comparison.

## Security

Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md), which also records the latest security scan and its known open items.

## Running Locally
```bash
./scripts/ci/guard.sh
```
