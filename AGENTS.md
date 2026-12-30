# AGENTS.md

Small benchmarks for Rust + Kani and Dafny verification, plus research notes on Rattle. This is a public repository with no GitHub Actions workflows, so checks are run locally.

## Build, test, lint

```
./scripts/ci/guard.sh
cd benchmarks/rust-kani-policies
cargo test
cargo kani        # needs Kani installed; not run by guard.sh
```



## Scan

Tools recorded in [SECURITY.md](SECURITY.md): Gitleaks and TruffleHog (secrets, full history), Trivy and OSV-Scanner (dependencies and configuration) and Semgrep `p/default` (static analysis), plus `cargo audit`, `cargo deny` and `cargo clippy`.
A scan finds known patterns; it does not show that the code has no flaws.

## Layout

- `benchmarks/rust-kani-policies/`: cap check with unit tests and a Kani proof.
- `benchmarks/dafny-state-machines/state_machine.dfy`: verify with Dafny; no script here runs it.
- `benchmarks/rattle-research/`: notes only, marked rejected for production.
- `scripts/ci/guard.sh`: the local gate. `docs-site/`: static page.

## Rules for AI agents

- Work on a branch. Do not push, merge, tag, release or publish without the maintainer's approval.
- Add a test for every behaviour change. Do not remove or weaken tests to get a pass.
- Report a check you did not run as "not run". Do not claim the code is secure or free of alerts.
- Say "mapped to" a standard, never "compliant with".
- No secrets, real personal data, or employer or client names in code, tests or docs; use made-up data.
- Do not add `.github/workflows/`, `.harness/`, `internal/` or `proprietary/`; `guard.sh` fails if they exist.
- `guard.sh` skips `cargo test` without failing when `cargo` is missing; check for the PASS line.
