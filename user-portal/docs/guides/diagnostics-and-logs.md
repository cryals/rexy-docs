# Diagnostics & Logs

## Network Doctor (16 Automated Checks)

Network Doctor executes 16 structured diagnostic checks covering internet connectivity, DNS resolution, server reachability, TLS handshakes, core process health, configuration validity, TUN/Proxy state, IPv4/IPv6 paths, DNS leak inspection, adapter conflicts, OS permissions, secret store health, and local port availability.

Click **Export Redacted Report** in the Diagnostics tab (or run `r3x diagnostics run`) to review safe diagnostic details with secrets scrubbed automatically.

## Live Monitoring & Redacted Logs

The **Monitoring** view plots real-time traffic throughput paths alongside live UI + Core CPU and RSS memory usage (`1m` / `5m` / `15m` / `1h` windows with Pause toggle).

All logs across **Application**, **Core**, **Subscription**, **Platform**, **Network**, and **Connection** categories are kept in bounded ring buffers and rotated files, automatically filtered through `r3x-security::Redactor` to strip UUIDs, passwords, private keys, and tokens before display or export.
