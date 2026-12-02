# Core Manager

R3X uses a **Smart Core Selection** engine so you do not have to manage core internals manually unless you want to:

1. **Per-profile override** (highest priority)
2. **Per-subscription override**
3. **Global preferred core**
4. **Automatic capability matching** (`Verified > Supported > Experimental`, prioritizing universal multi-protocol cores)

`Xray-core` and `sing-box` are bundled offline for immediate zero-download setup (plus `libtun2socks.so` inside the Android APK for full-device `TUN` mode). Fourteen embedded JSON manifests (`resources/core-manifests/*.json`) describe release sources, licenses, supported platforms/architectures, and SHA-256 digests, paired with 19 registered core adapters (`Xray-core`, `sing-box`, `Mihomo`, `Hysteria 2`, `WireGuard`, `AmneziaWG`, `NaiveProxy`, `Mieru`, `OpenVPN`, `shadowsocks-rust`, `V2Fly`, `Juicity`, `Brook`, `Tor`, plus external CLI bridges for `OpenConnect`, `IKEv2`, `SSTP`, `SoftEther`, and `OpenSSH TUN`). R3X validates SHA-256 checksums and safe archive paths before executing any downloaded or local override archive, while preserving your bundled baseline if you roll back.
