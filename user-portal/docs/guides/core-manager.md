# Core Manager

R3X uses a **Smart Core Selection** engine so you do not have to manage core internals manually unless you want to:

1. **Per-profile override** (highest priority)
2. **Per-subscription override**
3. **Global preferred core**
4. **Automatic capability matching** (`Verified > Supported > Experimental`)

Core binaries are described by machine-readable manifests containing exact release sources, licenses, supported platforms/architectures, and SHA-256 checksums. R3X verifies SHA-256 checksums and safe archive paths before executing any downloaded component.
