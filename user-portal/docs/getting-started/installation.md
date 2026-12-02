# Installation

R3X targets **Windows 10/11** (`x86_64`), **Linux** (Ubuntu, Debian, Fedora, Arch — X11 & Wayland), and **Android 10+** (API 29+, `arm64-v8a` / `x86_64`).

## Portable Packages & Build Scripts

=== "Windows"

    Build or extract the portable release archive (`r3x-1.2.0-windows-x86_64-portable.zip`), which bundles `r3x-app.exe`, `r3x-daemon.exe`, `r3x.exe` CLI, `cores/{xray.exe,sing-box.exe}`, `core-manifests/`, and `LICENSE.txt`:

    ```powershell
    .\packaging\windows\package-portable.ps1 -DistDir dist
    .\dist\r3x-app.exe
    ```

=== "Linux"

    Install Slint desktop build libraries, then build either directly or with the `.deb` / `AppImage` scripts:

    ```bash
    sudo apt-get install -y libdbus-1-dev libfontconfig1-dev libfreetype-dev \
      libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev libgl1-mesa-dev pkg-config
    ./packaging/linux/build-deb.sh
    # or:
    ./packaging/linux/build-appimage.sh
    ```

=== "Android"

    Requires Android SDK (compileSdk `36`, NDK `27.2.12479018`) and Rust `aarch64-linux-android` target:

    ```powershell
    .\packaging\android\build-android.ps1
    ```

## Building Workspace Binaries from Source

```powershell
git clone https://github.com/cryals/rexy-app.git
cd rexy-app
cargo build --release --locked -p r3x-app -p r3x-daemon -p r3x-cli
```
