# Windows Platform Architecture

- **Targets:** Windows 10 & Windows 11 (`x86_64`, `aarch64` subject to core availability).
- **UI & Privilege Separation:** The Slint desktop UI runs unprivileged; privileged TUN and route manipulation is scheduled for `r3x-daemon` via authenticated Named Pipes (`r3x-ipc`).
- **Secret Store:** `r3x-storage` stores credentials via Windows Credential Manager (`keyring` `windows-native-keyring-store`).
- **System Proxy & Tray (Wave 2):** Transactional registry/WinINet proxy toggling with rollback on failure, plus native System Tray and WiX/NSIS packaging in Wave 4.
