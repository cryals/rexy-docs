# Multi-Core Adapter Contract (`CoreAdapter`)

Every network core integrates behind `r3x_engine::CoreAdapter`:

- `id() -> CoreId` & `version() -> &str`
- `manifest() -> CoreManifest` & `capabilities() -> CoreCapabilities`
- `is_platform_supported(platform, arch) -> bool`
- `supports_profile(profile) -> SupportStatus` (`Verified`, `Supported`, `Experimental`, `Legacy`, `ImportOnly`, `Unsupported`, `Blocked`)
- `validate_profile(profile) -> Result<(), R3xError>`
- `generate_config(ctx) -> Result<GeneratedCoreConfig, R3xError>`
- `start(config, log_tx) -> Result<RunningCoreHandle, R3xError>`
- `health_check(handle) -> Result<CoreHealth, R3xError>`
- `collect_stats(handle) -> Result<CoreStats, R3xError>`
- `stop(handle)` & `cleanup(work_dir)`

## Smart Core Selection Priority

`CoreSelector::select` resolves overrides deterministically:

1. Per-profile `CorePreference::Preferred(CoreId)`
2. Per-subscription `CorePreference::Preferred(CoreId)`
3. Global `AppSettings::global_core_preference`
4. Automatic ranking (`Verified > Supported > Experimental`, universal primary cores preferred on ties)
