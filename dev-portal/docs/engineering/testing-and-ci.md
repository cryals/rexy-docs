# Testing & CI/CD

## Mandatory Workspace Checks

```powershell
cargo fmt --all -- --check
cargo check --workspace --locked
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked
cargo deny check licenses bans sources
```

## Test Layers

- **Unit & Property Tests:** FSM transitions, `RingBuffer` wraparound, `proptest` path sanitization, `r3x-security` archive/redaction/AEAD tests, SQLite migration & corruption recovery tests.
- **IPC Integration Tests:** Live `IpcServer` / `IpcClient` roundtrips verifying token auth, version mismatch errors, and oversized frame rejection.
- **Headless UI Smoke Tests:** `i-slint-backend-testing` tests instantiating `MainWindow`, toggling Light/AMOLED themes, verifying navigation, and checking SQLite persistence.
- **CI Workflows:** `rexy-app/.github/workflows/ci.yml` (Ubuntu 24.04 & Windows 2022) and `rexy-docs/.github/workflows/deploy-docs.yml` + `docs-ci.yml`.
