# R3X (Rexy) — Developer Documentation

Welcome to the engineering documentation for **R3X** (*Rust-powered Expressive Proxy*), built on Rust Edition `2024` (`rustc 1.100.0`) and **Slint `1.19`**.

## Staged Implementation Roadmap

| Wave | Scope | Status |
|---|---|---|
| **Wave 1** | Cargo workspace (`r3x-domain`, `r3x-security`, `r3x-storage`, `r3x-ipc`, `r3x-engine`), M3 Expressive UI kit, adaptive shell, dual-portal MkDocs | In active verification |
| **Wave 2** | Subscription parsers, primary core adapters (`Xray-core`, `sing-box`, `Mihomo`), desktop TUN/Proxy/daemon/tray/CLI | Scheduled |
| **Wave 3** | Full 60-screen Slint completion, routing/DNS/Network Doctor/monitoring, extended cores (`Hysteria 2`, `WireGuard`, `AmneziaWG`, `NaiveProxy`, `Mieru`, `OpenVPN`) | Scheduled |
| **Wave 4** | Android Gradle + `VpnService` + JNI, fuzzing, benchmarks, multi-OS installers, release pipeline | Scheduled |

## Quick Links

- [Workspace & Layers](architecture/overview.md)
- [Engine & 10-State FSM](architecture/engine-fsm.md)
- [CoreAdapter Contract](cores/adapter-contract.md)
- [Material 3 Expressive UI Kit](ui/material-3-expressive.md)
- [User Portal](https://cryals.github.io/rexy-docs/users/)
