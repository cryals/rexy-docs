# Troubleshooting

## Database Corruption Recovery

If `r3x.db` becomes corrupted after an unexpected power loss, R3X detects the failure via `PRAGMA quick_check` on startup, quarantines the damaged file to `r3x.db.corrupt.<timestamp>`, and initializes a fresh database cleanly.

## Secret Store Unavailable on Linux

On headless Linux or minimal window managers without a running D-Bus Secret Service daemon (e.g. `gnome-keyring` or `kwallet`), R3X reports `E_SECRET_STORE` instead of storing credentials in plaintext. Start a Secret Service provider or use an encrypted backup workflow.

## Connection Stays Disconnected or Shows Error

R3X never shows **Connected** unless core health checks pass. Check **Diagnostics & Logs** for the exact `E_*` error code and technical reason.
