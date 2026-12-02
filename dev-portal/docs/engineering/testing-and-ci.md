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

- **Unit & Property Tests:** FSM transitions, `RingBuffer` wraparound, `proptest` path sanitization & URI parsing, `r3x-security` archive/redaction/AEAD tests, SQLite migration & corruption quarantine recovery.
- **Core & Diagnostics Tests:** All 14 embedded manifests (`cores_tests`), all 19 `CoreAdapter` config generators, archive install/rollback, real local TCP subprocess handshake, 16-check `NetworkDoctor`, routing presets & DNS leak checks (`diagnostics_tests`).
- **IPC & Networking Integration Tests:** Live `IpcServer` / `IpcClient` roundtrips (256-bit constant-time token auth, version mismatch errors, 4 MiB frame rejection), transactional proxy rollback & crash recovery (`network_tests`).
- **Headless UI & CLI Tests:** `i-slint-backend-testing` (`ui_smoke`) verifying onboarding gate, Light/AMOLED themes, reactive `R3xI18n` locale parity & switching (`en`, `ru`, `uk`, `be`, `kk`), reduced motion, VLESS SQLite import, routing presets, raw Xray & sing-box 1.14 config previews, and encrypted `.r3xbak` backup; plus `r3x` CLI `--json` roundtrips (`cli_tests`).
- **Live Windows & Android Verification:** Verified live Windows desktop UI telemetry/theming/i18n switching + `sing-box.exe check -c` schema validation, plus physical Xiaomi MI MAX 2 (`arm64-v8a`) IME inset lifting, server ping diagnostics, and full-device `TUN` routing via `Xray-core` and `sing-box`.
- **Fuzz & Criterion Benchmarks:** Four `cargo-fuzz` targets (`fuzz_uri_parser`, `fuzz_import_payload`, `fuzz_redactor`, `fuzz_ipc_frame` under `fuzz/`) and Criterion benchmarks (`cargo bench -p r3x-diagnostics`).

## CI Workflows

- **`rexy-app/.github/workflows/`:** `ci.yml`, `windows.yml`, `linux.yml`, `android.yml`, `integration.yml`, `security.yml`, `benchmarks.yml`, `release.yml`.
- **`rexy-docs/.github/workflows/`:** `docs-ci.yml` (`mkdocs build --strict`) and `deploy-docs.yml` (unified GitHub Pages deployment).
