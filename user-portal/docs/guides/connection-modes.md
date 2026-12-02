# Connection Modes

R3X distinguishes clearly between **TUN**, **Proxy**, and **Mixed** modes:

| Mode | What Traffic Is Routed | Best For |
|---|---|---|
| **TUN** | Creates a virtual network adapter (`Wintun`/privileged TUN on desktop, Android `VpnService` + `libtun2socks.so` on mobile) so TCP, UDP, and DNS from system apps flow through the tunnel. | Full-device routing, browsers, games, and apps without proxy settings. |
| **Proxy** | Starts local HTTP/SOCKS5 endpoints and configures supported OS proxy settings. | Browsers and proxy-aware tools without elevated privileges. |
| **Mixed** | Combines TUN capture with local proxy listeners when supported by the active core and platform. | Hybrid desktop workflows. |

Unsupported modes for a selected core or platform are disabled with an explanation rather than failing silently.
