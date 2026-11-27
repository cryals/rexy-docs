# Workspace & Architectural Layers

`rexy-app` separates presentation, orchestration, cryptography, persistence, IPC, OS networking, diagnostics, and CLI/daemon binaries into an 11-crate Cargo workspace:

```mermaid
flowchart TD
    UI["r3x-app (Slint UI + src/ + android_jni.rs)"] --> Engine["r3x-engine"]
    UI --> Cores["r3x-cores (19 adapters)"]
    UI --> Profiles["r3x-profiles"]
    UI --> Diag["r3x-diagnostics (Doctor + Telemetry)"]
    UI --> Net["r3x-network"]
    UI --> Storage["r3x-storage"]
    CLI["r3x CLI"] --> IPC["r3x-ipc"]
    CLI --> Cores
    CLI --> Profiles
    CLI --> Diag
    Daemon["r3x-daemon"] --> IPC
    Daemon --> Engine
    Daemon --> Cores
    Daemon --> Net
    Daemon --> Storage
    Cores --> Engine
    Cores --> Security["r3x-security"]
    Cores --> Domain["r3x-domain"]
    Profiles --> Security
    Profiles --> Domain
    Diag --> Cores
    Diag --> Net
    Diag --> Security
    Diag --> Domain
    IPC --> Security
    IPC --> Domain
    Engine --> Security
    Engine --> Domain
    Storage --> Security
    Storage --> Domain
    Net --> Domain
```

## Workspace Crates

| Crate | Responsibility | Android Target Safe |
|---|---|---|
| `r3x-domain` | Domain models (`Profile`, `Subscription`, `CoreManifest`, `ConnectionState`, `RoutingRule`, `DnsConfig`), `RingBuffer`, `R3xError` | Yes |
| `r3x-security` | `Redactor`, safe `zip`/`tar.gz` extraction, SHA-256 verification, Argon2id + XChaCha20-Poly1305 `.r3xbak` backups, 256-bit IPC tokens | Yes |
| `r3x-storage` | SQLite WAL repository, forward-only migrations, `PRAGMA quick_check` quarantine recovery, `SecretStore` + `AndroidKeystoreBridge` | Yes (`keyring` desktop-gated) |
| `r3x-ipc` | Versioned length-prefixed JSON protocol (`<= 4 MiB`) + token-authenticated Named Pipe / Unix domain socket | Desktop (`Windows` / `Linux`) |
| `r3x-engine` | 10-state FSM, `CoreAdapter` trait, `CoreSelector`, bounded `LogHub` & `EngineEvent` bus | Yes |
| `r3x-profiles` | Multi-format URI, Base64, Clash YAML (`serde-saphyr`), JSON, WireGuard/AWG, OpenVPN parsers, untrusted headers, QR SVG/PNG | Yes |
| `r3x-cores` | `CoreManager` (14 embedded manifests, SHA-256 verification & rollback), `SupervisedProcess`, 19 `CoreAdapter` implementations | Yes |
| `r3x-network` | Transactional `SystemProxyManager` with startup recovery, `KillSwitchManager`, TUN & interface/port probes | Yes |
| `r3x-diagnostics` | `RoutingManager`, `DnsManager` leak/probe checks, 16-check `NetworkDoctor`, `TelemetryHub` (`sysinfo` + SVG chart path builders) | Yes |
| `r3x-daemon` | Background IPC daemon hosting `R3xEngine` and all 19 core adapters (`apps/r3x-daemon`) | Desktop (`Windows` / `Linux`) |
| `r3x-cli` | JSON-capable CLI (`r3x`) for status, profiles, subscriptions, cores, diagnostics, logs, and recovery (`apps/r3x-cli`) | Desktop (`Windows` / `Linux`) |
