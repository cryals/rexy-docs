# Installation

R3X targets **Windows 10/11**, **Linux** (Ubuntu, Debian, Fedora, Arch — X11 & Wayland), and **Android 10+**.

## Building from Source (Wave 1 Preview)

Currently, R3X can be compiled directly from `rexy-app` using Rust `1.100.0`:

=== "Windows"

    ```powershell
    git clone https://github.com/cryals/rexy-app.git
    cd rexy-app
    cargo build --release --locked
    .\target\release\r3x-app.exe
    ```

=== "Linux"

    ```bash
    sudo apt-get install -y libdbus-1-dev libfontconfig1-dev libfreetype-dev \
      libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev libgl1-mesa-dev pkg-config
    git clone https://github.com/cryals/rexy-app.git
    cd rexy-app
    cargo build --release --locked
    ./target/release/r3x-app
    ```

Prebuilt installers (`.exe`/`.msi`, `.deb`, `.rpm`, `.AppImage`, `.apk`/`.aab`) are scheduled for Wave 4 packaging.
