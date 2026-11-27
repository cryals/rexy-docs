# R3X (Rexy) — User Guide

**R3X** (*Rust-powered Expressive Proxy*) — *"Many cores. One experience."*

R3X is an independent, open-source (`GPL-3.0-only`), cross-platform multi-core VPN and proxy client powered by **Rust** and **Slint** with a native **Material 3 Expressive** interface.

!!! info "Development Status"
    R3X is currently under active staged development. Wave 1 establishes the workspace foundation, typed connection engine, encrypted storage, authenticated local IPC, and native Slint UI shell. Subscription HTTP importers, concrete network core adapters, and OS platform installers follow in Waves 2–4.

## Core Principles

- **Multi-Core Flexibility:** Unified support planned across Xray-core, sing-box, Mihomo, Hysteria 2, WireGuard, AmneziaWG, NaiveProxy, Mieru, and OpenVPN.
- **No Telemetry or Ads:** Telemetry is completely disabled by default. No accounts, upsells, or commercial VPN lock-in.
- **Privacy First:** Credentials stay in your OS secure store (Windows Credential Manager, Linux Secret Service, Android Keystore), and sensitive strings are automatically redacted from logs.

## Explore

- [Installation](getting-started/installation.md)
- [Quick Start](getting-started/quick-start.md)
- [Connection Modes (TUN / Proxy / Mixed)](guides/connection-modes.md)
- [Privacy & Security](security/privacy-and-security.md)
- [Developer Portal](https://cryals.github.io/rexy-docs/developers/)
