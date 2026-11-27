# Contributing to R3X

1. Read `AGENTS.md` and `docs/IMPLEMENTATION-STATUS.md` in `rexy-app` before starting changes.
2. Keep `material-1.1.0/` and reference design folders unmodified.
3. Ensure all changes pass `cargo fmt --all -- --check`, `cargo clippy --workspace --all-targets -- -D warnings`, and `cargo test --workspace`.
4. Never commit secrets, keystores, or unredacted test fixtures.
5. Update both `rexy-app/docs/` and the corresponding `rexy-docs` portal pages whenever user-facing behavior or architecture changes.
