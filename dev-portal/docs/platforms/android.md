# Android Platform Architecture

- **Minimum OS:** Android 10 (API 29), `targetSdk = 36`, ABIs `arm64-v8a` (`aarch64-linux-android`) and `x86_64`.
- **UI Backend:** Slint `1.19` (`backend-android-activity-06`) via `#[unsafe(no_mangle)] fn android_main(...)` in `r3x_app_lib` (`cdylib`).
- **VPN & JNI Integration (`platform/android/` + `src/android_jni.rs`):**
  - `MainActivity.kt` configures R3X data directory (`setDataDir`), registers the AndroidKeyStore bridge (`initKeystoreBridge`), and drives `VpnService.prepare()`.
  - `R3xVpnService.kt` starts an Android foreground VPN service, applies `addDisallowedApplication("dev.rexy.r3x")` self-exclusion, builds the TUN interface, detaches the file descriptor, and hands it via JNI (`onVpnTunnelEstablished` / `onVpnTunnelRevoked` / `onNetworkChanged`) into `R3xController`.
  - `R3xKeystoreStore.kt` provides AES-256-GCM wrapped secret persistence backed by AndroidKeyStore for `r3x_storage::register_android_keystore_bridge`.
- **Packaging Scripts:** `packaging/android/build-android.ps1` and `build-android.sh` cross-compile `r3x_app_lib` with NDK `27.2.12479018` and assemble the Android APK via Gradle (`AGP 8.9.1`, Kotlin `2.1.20`).
- **Why Not Desktop Subprocess Model:** Android target API >= 29 restricts executing arbitrary downloaded binaries from app data directories (`W^X` / SELinux); Android builds integrate cores via native shared libraries / permitted bundles rather than downloading raw binaries at runtime.
