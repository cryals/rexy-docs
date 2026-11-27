# Linux Platform Architecture

- **Targets:** Ubuntu, Debian, Fedora, Arch Linux (`x86_64`, `aarch64`) across X11 and Wayland (GNOME / KDE Plasma).
- **Secret Store:** D-Bus Secret Service (`zbus-secret-service-keyring-store`). Refuses silent plaintext fallback (`E_SECRET_STORE`) when no Secret Service daemon is running.
- **IPC Permissions:** Local Unix Domain Sockets are created with `0600` POSIX permissions and constant-time 256-bit token authentication.
- **Networking & Capabilities:** Supports System Proxy snapshots (`gsettings` / environment) and privileged TUN (`CAP_NET_ADMIN` / `/dev/net/tun` checks).
- **Packaging (`packaging/linux/`):**
  - `dev.rexy.r3x.desktop` and `dev.rexy.r3x.metainfo.xml` provide desktop integration & AppStream metadata.
  - `build-deb.sh`, `build-appimage.sh`, and `r3x.spec` package `.deb`, `AppImage` / portable tarball, and RPM builds.
