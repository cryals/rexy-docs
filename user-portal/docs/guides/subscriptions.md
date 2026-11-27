# Subscriptions & Profiles

R3X stores subscriptions and server profiles locally in a version-migrated SQLite database (`r3x.db`) while preserving your custom profile names and favorite flags across refreshes.

## Supported Sources & Formats

- Remote subscription URLs (`http://` / `https://`, strictly bounded to `10 MiB` payloads)
- Clipboard & QR code imports (crisp SVG export & PNG image decode)
- Local Base64, Clash/Mihomo YAML, Xray/sing-box/SIP008 JSON, WireGuard/AmneziaWG INI, and OpenVPN (`.ovpn`) configuration files
- Individual protocol URIs (`vless://`, `vmess://`, `trojan://`, `ss://`, `hy2://`, `tuic://`, `anytls://`, `naive+https://`, `mieru://`, `juicity://`, `socks5://`, `http://`, `ssh://`, `brook://`)

!!! warning "Safe Parsing Guarantee"
    All subscription metadata (titles, traffic counters, expiration timestamps, provider notices) is treated as untrusted input. Failed refreshes never overwrite your last working profile list, and unlimited traffic plans display total bytes transferred without misleading percentage bars.
