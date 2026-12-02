# R3X (Rexy) — Developer Documentation

Welcome to the engineering documentation for **R3X** (*Rust-powered Expressive Proxy*), built on Rust Edition `2024` (`rustc 1.100.0`) and **Slint `1.19`**.

## Release Status (`v1.2.0`)

| Wave | Scope | Status |
|---|---|---|
| **Wave 1** | Cargo workspace (`r3x-domain`, `r3x-security`, `r3x-storage`, `r3x-ipc`, `r3x-engine`), M3 Expressive UI kit, adaptive shell, dual-portal MkDocs | **Verified** |
| **Wave 2** | Subscription parsers, primary core adapters (`Xray-core`, `sing-box`, `Mihomo`), desktop TUN/Proxy/daemon/tray/CLI | **Verified** |
| **Wave 3** | Complete M3 Expressive Slint screens, routing/DNS/Network Doctor/monitoring, all 19 core adapters & 14 embedded manifests | **Verified** |
| **Wave 4** | Android Gradle + `R3xVpnService` + `libtun2socks.so` + JNI/Keystore, fuzz harnesses, Criterion benchmarks, packaging & CI/CD workflows | **Verified** |
| **v1.2.0** | Key-based i18n (`en`/`ru`/`uk`/`be`/`kk` + `<data_dir>/locales/`), bundled offline cores (`Xray-core`, `sing-box 1.14+`, `libtun2socks.so`), ICMP/TLS probes, Desktop & Mobile UX overhaul, live Android `TUN` verification | **Verified** |

!!! info "Hardware & CI Validation Scope"
    All 51 workspace unit/integration/UI/CLI tests, `cargo fmt`, `cargo clippy --all-targets -D warnings`, `cargo deny`, `cargo audit` (0 vulnerabilities), `fuzz/` check, Windows `x86_64` portable packaging + UI screenshots (`960x700`, Kazakh/Russian live i18n, unclipped scrollviews), physical Android `arm64-v8a` (Xiaomi MI MAX 2, API 32) live `TUN` routing via `Xray-core` and `sing-box` + `libtun2socks.so`, and strict docs builds are verified. Live Linux Wayland/X11 GPU compositor walkthroughs and multi-hour (`8h–24h`) soak tests remain outside local Windows execution bounds (Linux `.deb`/AppImage packaging runs in GitHub Actions).

## Quick Links

- [Workspace & Layers](architecture/overview.md)
- [Engine & 10-State FSM](architecture/engine-fsm.md)
- [CoreAdapter Contract](cores/adapter-contract.md)
- [Material 3 Expressive UI Kit](ui/material-3-expressive.md)
- [Android Platform Architecture](platforms/android.md)
- [Testing & CI/CD](engineering/testing-and-ci.md)
- [User Portal](https://cryals.github.io/rexy-docs/users/)
