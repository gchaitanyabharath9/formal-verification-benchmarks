# Architecture

Independent benchmarks; they share no code.

| Path | Tool | Property |
| --- | --- | --- |
| `benchmarks/rust-kani-policies/src/lib.rs` | Kani | If `within_cap` returns true, `spent <= cap`, for all `u64` inputs. |
| `benchmarks/dafny-state-machines/state_machine.dfy` | Dafny | `Terminal` is absorbing under `Step`. |
| `benchmarks/rattle-research/` | none | Comparison notes, no code. |

`scripts/ci/guard.sh` rejects workflow and private directories, then runs `cargo test` for the Rust crate when `cargo` is available. It does not run Kani or Dafny, so a passing gate does not mean the proofs were checked.
