# Storage & Security Engineering

## SQLite Persistence (`r3x-storage`)

- WAL mode (`PRAGMA journal_mode = WAL`), foreign key enforcement (`PRAGMA foreign_keys = ON`), forward-only `schema_migrations`.
- **Corruption Recovery:** Startup `PRAGMA quick_check` quarantines damaged files (`r3x.db.corrupt.<timestamp>`) and initializes a clean schema without crashing.

## Security Primitives (`r3x-security`)

- **Redaction:** `Redactor` masks URI credentials, sensitive JSON/YAML/INI fields, Bearer tokens, and query tokens before logs or diagnostic exports leave memory.
- **Safe Archive Extraction:** `extract_zip_safely` and `extract_targz_safely` enforce relative-only paths, ban symlinks/hardlinks, and cap file counts and decompressed byte totals.
- **Backup Encryption:** `encrypt_backup` / `decrypt_backup` use Argon2id + XChaCha20-Poly1305 with `zeroize` cleanup.
