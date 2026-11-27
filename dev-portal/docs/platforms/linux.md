# Linux Platform Architecture

- **Targets:** Ubuntu, Debian, Fedora, Arch Linux (`x86_64`, `aarch64`) on X11 and Wayland (GNOME / KDE Plasma).
- **Secret Store:** Uses D-Bus Secret Service (`zbus-secret-service-keyring-store`). Refuses silent plaintext fallback if no Secret Service daemon is available.
- **IPC Permissions:** Local Unix Domain Sockets are created with `0600` mode and authenticated via 256-bit IPC tokens.
- **Networking & Packaging (Wave 2 & 4):** Minimal capabilities (`CAP_NET_ADMIN` for daemon/core), systemd integration, and `.deb`/`.rpm`/`AppImage` packages.
