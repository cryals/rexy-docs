# Subscriptions & Profiles

R3X stores subscriptions and server profiles locally in a version-migrated SQLite database (`r3x.db`) while preserving your custom profile names and favorites across updates.

## Supported Sources (Architecture & Roadmap)

- Remote subscription URLs (`http://` / `https://`, bounded to 10 MiB payloads)
- Clipboard & QR code imports
- Local JSON, YAML, Base64, WireGuard, and OpenVPN config files
- Individual protocol URIs (`vless://`, `vmess://`, `trojan://`, `ss://`, `hy2://`, `tuic://`, etc.)

!!! warning "Safe Parsing Guarantee"
    All subscription metadata (titles, traffic counters, expiration timestamps, provider notices) is treated as untrusted input. Failed refreshes never overwrite your last working profile list, and unlimited traffic plans display total bytes transferred without misleading percentage bars.
