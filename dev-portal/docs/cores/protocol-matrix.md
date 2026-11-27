# Protocol Compatibility Matrix

`r3x-domain::ProtocolType` models 45 proxy, VPN, and overlay variants cleanly separated from `TransportConfig`, `SecurityConfig`, and `FlowType`.

!!! note "Support Status Policy"
    - **Supported**: URI/config parser, `CoreAdapter` config mapping, validation, and automated unit tests pass (`r3x-profiles` + `r3x-cores`).
    - **Verified**: End-to-end verified against an external live core binary & remote endpoint.
    - **ImportOnly**: Parsed cleanly into domain models; requires dedicated upstream daemon/tooling outside R3X's primary adapters.
    - **Blocked**: Intentionally rejected for cryptographic hazards (`PPTP`, unencrypted `L2TP`).

## Implemented Adapters (19 Total in `r3x-cores`)

- **Universal Cores (`Supported`):** `Xray-core` (`MPL-2.0`), `sing-box` (`GPL-3.0`), `Mihomo` (`GPL-3.0`) covering `VLESS` (`XTLS Vision`, `REALITY`, `VLESS Encryption`, `XHTTP`), `VMess`, `Trojan`, `Shadowsocks` (`AEAD`), `Shadowsocks 2022`, `Hysteria 2`, `TUIC v5`, `AnyTLS`, `ShadowTLS v3`, `SOCKS4/4a/5`, `HTTP/HTTPS`, `Snell`, `SSH`.
- **Dedicated & Extended Adapters (`Supported`):** `Hysteria2Adapter`, `WireGuardAdapter`, `AmneziaWgAdapter` (`Jc/Jmin/Jmax/S1-S4/H1-H4/I1-I5`), `NaiveProxyAdapter`, `MieruAdapter`, `OpenVpnAdapter` (strictly out-of-process CLI), `ShadowsocksRustAdapter`, `V2FlyAdapter`, `JuicityAdapter`, `BrookAdapter`, `TorAdapter` (`obfs4`/`webtunnel`/`snowflake`).
- **External CLI Bridges (`Experimental`):** `OpenConnect`, `IKEv2`, `SSTP`, `SoftEther`, `OpenSSH TUN` (`ExternalCliVpnAdapter`).
- **Mesh & Niche Protocols (`ImportOnly`):** `MASQUE`, `TrustTunnel`, `Sudoku`, `MTProto`, `Tailscale`, `Headscale`, `ZeroTier`, `Nebula`.
- **Security Blocks (`Blocked`):** `PPTP` and cleartext `L2TP` are rejected by validation.
