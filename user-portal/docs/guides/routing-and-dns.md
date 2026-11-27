# Routing & DNS

R3X lets you inspect and edit traffic routing rules visually without hand-editing raw JSON:

- **Matchers:** Domain, Domain Suffix, IP/CIDR, GeoIP/GeoSite, Application/Process, Port, Protocol, and Rule Sets.
- **Actions:** `Proxy`, `Direct`, `Block`, or a specific profile.
- **DNS Management:** Supports System DNS, Custom DNS, DNS-over-HTTPS (DoH), DNS-over-TLS (DoT), and DNS-over-QUIC (DoQ) when backed by a compatible core.

!!! note "Honest Security Framing"
    Encrypted DNS protects resolver queries against passive tampering and ISP snooping, but does not by itself guarantee against all application-level traffic leaks. Use **TUN** mode with **Strict Tunnel DNS** and **Network Doctor** leak checks for stronger isolation.
