# Workspace & Architectural Layers

`rexy-app` separates presentation, orchestration, security, persistence, IPC, and OS networking into strict Cargo workspace boundaries:

```mermaid
flowchart TD
    UI["r3x-app (Slint UI + src/)"] --> Engine["r3x-engine"]
    CLI["r3x CLI / Daemon (Wave 2)"] --> IPC["r3x-ipc"]
    IPC --> Engine
    Engine --> Domain["r3x-domain"]
    Engine --> Security["r3x-security"]
    Storage["r3x-storage"] --> Domain
    Storage --> Security
```

## Wave 1 Crates

| Crate | Responsibility | Android Target Safe |
|---|---|---|
| `r3x-domain` | Domain models (`Profile`, `Subscription`, `CoreManifest`, `ConnectionState`), `RingBuffer`, `R3xError` | Yes |
| `r3x-security` | `Redactor`, safe `zip`/`tar.gz` extraction, SHA-256 verification, Argon2id + XChaCha20-Poly1305 backups | Yes |
| `r3x-storage` | SQLite WAL repository, migrations, corruption quarantine recovery, `SecretStore` | Yes (desktop `keyring` target-gated) |
| `r3x-ipc` | Versioned length-prefixed JSON protocol + token-authenticated Named Pipe / Unix domain socket | Desktop (`Windows` / `Linux`) |
| `r3x-engine` | 10-state FSM, `CoreAdapter` trait, `CoreSelector`, bounded `LogHub` & `EngineEvent` bus | Yes |
