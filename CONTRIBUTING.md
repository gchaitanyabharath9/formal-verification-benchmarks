# Contributing

Issues and pull requests are welcome. Keep changes small.

- Run `./scripts/ci/guard.sh` before a pull request. There are no GitHub Actions workflows; checks are run locally.
- If you change a proof, run `cargo kani` or Dafny on it and say so in the pull request; the gate does not run them.
- State only what a proof shows. Do not add private or client material.

Report security problems privately; see [SECURITY.md](SECURITY.md).
