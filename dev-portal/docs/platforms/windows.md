# Windows Platform Architecture

- **Targets:** Windows 10 & Windows 11 (`x86_64-pc-windows-msvc` primary; `aarch64-pc-windows-msvc` cross-check workflow in CI).
- **UI & Privilege Separation:** The Slint desktop UI runs unprivileged (`r3x-app.exe`); background orchestration and elevated TUN workflows run through `r3x-daemon.exe` over token-authenticated local Named Pipes (`r3x-ipc`).
- **Secret Store:** `r3x-storage` stores credentials in Windows Credential Manager via `keyring` (`windows-native-keyring-store`).
- **System Proxy & Recovery:** `r3x-network` wraps WinINet / `HKCU\...\Internet Settings` proxy changes in transactional snapshots with crash-recovery markers (`recover_network_state()`).
- **Packaging (`packaging/windows/`):**
  - `package-portable.ps1` builds release `r3x-app.exe`, `r3x-daemon.exe`, and `r3x.exe`, bundles offline `cores/{xray.exe,sing-box.exe}` + `core-manifests/` + `LICENSE.txt` + `THIRD-PARTY-NOTICES.md` into `r3x-1.2.0-windows-x86_64-portable.zip`, generates CycloneDX SBOM (`r3x-sbom.cdx.json`), and writes `SHA256SUMS.txt`.
  - `r3x-installer.iss` provides an Inno Setup 6 Windows installer definition.
