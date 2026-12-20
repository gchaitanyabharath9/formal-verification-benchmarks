# Rattle (AnTT) Research Comparison Notes

> **Status:** Isolated offline research benchmark only (`REJECTED FOR PRODUCTION`).

## Architectural Trade-offs
| Dimension | Rattle (AnTT) | Rust + Kani / Verus | Dafny (`--target:java`) |
|---|---|---|---|
| Target Platforms | x86-64 Linux only | Multi-arch + WASM | JVM (multi-arch) |
| Production Readiness | Research prototype | Production-grade | Production-grade |
| Container Footprint | Unmaintained research deps | Minimal / `distroless` | Standard JRE |
