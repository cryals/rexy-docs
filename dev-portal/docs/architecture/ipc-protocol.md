# Local IPC Protocol (`r3x-ipc`)

R3X separates the privileged/background networking engine from UI and CLI clients using a local versioned IPC channel (`interprocess` Named Pipes on Windows, Unix Domain Sockets with `0600` permissions on Linux).

## Frame Format

- 4-byte big-endian payload length (`1 <= len <= 4 MiB`)
- UTF-8 JSON `IpcRequest` / `IpcResponse` carrying `protocol_version = 1`, `request_id: Uuid`, and `auth_token`

## Security Rules

- `auth_token` is a 256-bit cryptographically random hex token verified in constant time (`subtle::ConstantTimeEq`).
- Requests with mismatched `protocol_version` receive structured `E_IPC_VERSION_MISMATCH` responses containing both `server_version` and `client_version`.
- Oversized frames (`> 4 MiB`) are rejected before allocating payload buffers.
