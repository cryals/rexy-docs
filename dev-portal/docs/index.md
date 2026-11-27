# R3X (Rexy) — Developer Documentation

Welcome to the engineering documentation for **R3X** (*Rust-powered Expressive Proxy*), built on Rust Edition `2024` (`rustc 1.100.0`) and **Slint `1.19`**.

## Release Status (`v0.1.0` — Release Candidate)

| Wave | Scope | Status |
|---|---|---|
| **Wave 1** | Cargo workspace (`r3x-domain`, `r3x-security`, `r3x-storage`, `r3x-ipc`, `r3x-engine`), M3 Expressive UI kit, adaptive shell, dual-portal MkDocs | **Verified** |
| **Wave 2** | Subscription parsers, primary core adapters (`Xray-core`, `sing-box`, `Mihomo`), desktop TUN/Proxy/daemon/tray/CLI | **Verified** |
| **Wave 3** | Complete M3 Expressive Slint screens, routing/DNS/Network Doctor/monitoring, all 19 core adapters & 14 embedded manifests | **Verified** |
| **Wave 4** | Android Gradle + `R3xVpnService` + JNI/Keystore bridge, fuzz harnesses, Criterion benchmarks, packaging & CI/CD workflows | **Implemented & Locally Verified** |

!!! info "Hardware Validation Scope"
    Desktop Rust/Slint headless suites, local Windows portable builds, Android `aarch64-linux-android` NDK compilation + APK bundling, security audits, and strict docs builds have passed locally. Live Linux Wayland/X11 interactive GUI walkthroughs, physical Android `VpnService` device runs, and 8–24h tunnel soak tests remain outside CI simulation bounds until run on target hardware.

## Quick Links

- [Workspace & Layers](architecture/overview.md)
- [Engine & 10-State FSM](architecture/engine-fsm.md)
- [CoreAdapter Contract](cores/adapter-contract.md)
- [Material 3 Expressive UI Kit](ui/material-3-expressive.md)
- [Android Platform Architecture](platforms/android.md)
- [Testing & CI/CD](engineering/testing-and-ci.md)
- [User Portal](https://cryals.github.io/rexy-docs/users/)
