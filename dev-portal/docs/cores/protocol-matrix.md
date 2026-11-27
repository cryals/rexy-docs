# Protocol Compatibility Matrix (Baseline Catalog)

`r3x-domain::ProtocolType` models 45 distinct proxy, VPN, and overlay protocol variants separately from `TransportConfig`, `SecurityConfig`, and `FlowType`.

!!! note "Support Status Policy"
    **Supported** means configuration mapping exists. **Verified** is assigned strictly after automated integration tests pass against a real local core instance.

## Integration Waves

- **Wave 2 (Primary Universal Cores):** `Xray-core` (MPL-2.0), `sing-box` (GPL-3.0), `Mihomo` (GPL-3.0) covering `VLESS`, `VMess`, `Trojan`, `Shadowsocks`, `Shadowsocks 2022`, `Hysteria 2`, `TUIC v5`, `AnyTLS`, `ShadowTLS v3`, `SOCKS5`, `HTTP/HTTPS`, `REALITY`, `XTLS Vision`, `XHTTP`, `WebSocket`, `gRPC`, `HTTPUpgrade`.
- **Wave 3 (Extended Cores & VPNs):** `Hysteria 2`, `WireGuard`, `AmneziaWG`, `NaiveProxy`, `Mieru`, `OpenVPN` (out-of-process CLI), `shadowsocks-rust`, `Juicity`, `Brook`, `Tor`, `OpenConnect`, `IKEv2/IPsec`, `SSTP`, `SoftEther`, `OpenSSH TUN`.
- **Security Exclusions:** `PPTP` is explicitly omitted as insecure; unencrypted `L2TP` without IPsec is never presented as a secure VPN.
