# Privacy & Security

- **Zero Telemetry:** R3X collects zero usage analytics by default.
- **OS Secret Storage:** Sensitive credentials are kept in Windows Credential Manager, Linux Secret Service, or Android Keystore (`r3x-storage`). If no secure backend is accessible, R3X refuses plaintext disk storage.
- **Encrypted Backups:** Backups can be encrypted with **Argon2id** key derivation and **XChaCha20-Poly1305** authenticated encryption.
- **Local Loopback Binding:** Local HTTP/SOCKS proxy listeners bind to `127.0.0.1` by default unless LAN sharing is explicitly enabled.
