# Android Platform Architecture

- **Minimum OS:** Android 10 (API 29), ABIs `arm64-v8a` (`aarch64-linux-android`) and `x86_64`.
- **UI Backend:** Slint `1.19` (`backend-android-activity-06`) via `#[unsafe(no_mangle)] fn android_main(...)` in `r3x_app_lib` (`cdylib`).
- **VPN Integration (Wave 4):** Persistent Gradle project (`platform/android/`) hosting `R3xVpnService` (`android.net.VpnService` + `ForegroundService` + JNI tunnel FD handoff + Android Keystore JNI bridge via `r3x_storage::register_android_keystore_bridge`).
- **Why Not Desktop Subprocess Model:** Android restricts downloading and executing arbitrary binaries from app data directories on target API >= 29; Android builds integrate compatible cores via native shared libraries / permitted bundles.
