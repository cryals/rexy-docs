# R3X (Rexy) — User Guide

**R3X** (*Rust-powered Expressive Proxy*) — *"Many cores. One experience."*

R3X is an independent, open-source (`GPL-3.0-only`), cross-platform multi-core VPN and proxy client powered by **Rust** and **Slint** with a native **Material 3 Expressive** interface.

!!! info "Version 1.2.0 Release Status"
    R3X `v1.2.0` ships the full Rust workspace (`r3x-app`, `r3x-daemon`, `r3x` CLI), SQLite + OS keystore persistence, all 19 core adapters with 14 embedded core manifests, bundled offline cores (`Xray-core` + `sing-box` across Windows, Linux, and Android, plus `libtun2socks.so` on Android), key-based localization (`English`, `Русский`, `Українська`, `Беларуская`, `Қазақша` + custom JSON overrides), Network Doctor, refreshed Material 3 Expressive Desktop & Mobile layouts, and hardware-verified Android `R3xVpnService` `TUN` routing.

## Core Principles

- **Multi-Core Flexibility:** Unified configuration across Xray-core, sing-box, Mihomo, Hysteria 2, WireGuard, AmneziaWG, NaiveProxy, Mieru, OpenVPN (external CLI), shadowsocks-rust, V2Fly, Juicity, Brook, Tor, and external VPN adapters.
- **No Telemetry or Ads:** Telemetry is completely disabled by default. No accounts, upsells, or commercial VPN lock-in.
- **Privacy First:** Credentials stay in your OS secure store (Windows Credential Manager, Linux Secret Service, Android Keystore), and sensitive strings are automatically redacted from logs and support exports.

## Explore

- [Installation](getting-started/installation.md)
- [Quick Start](getting-started/quick-start.md)
- [Connection Modes (TUN / Proxy / Mixed)](guides/connection-modes.md)
- [Privacy & Security](security/privacy-and-security.md)
- [Developer Portal](https://cryals.github.io/rexy-docs/developers/)
