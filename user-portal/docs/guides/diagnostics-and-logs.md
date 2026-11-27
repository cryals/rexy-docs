# Diagnostics & Logs

## Network Doctor

Network Doctor runs structured checks covering internet connectivity, DNS resolution, server reachability, TLS handshakes, core process health, configuration validity, TUN/Proxy state, IPv4/IPv6 paths, DNS leaks, adapter conflicts, permissions, and local port availability.

## Centralized Redacted Logs

All logs across **Application**, **Core**, **Subscription**, **Platform**, **Network**, and **Connection** categories are stored in bounded ring buffers and rotated log files.

Every log line and exported diagnostic report automatically passes through `r3x-security::Redactor` to strip UUIDs, passwords, private keys, and tokens before display or export.
