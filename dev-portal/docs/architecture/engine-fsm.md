# R3X Engine & 10-State Connection FSM

`R3xEngine` enforces strict typed transitions validated by `ConnectionState::can_transition_to()`:

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Preparing
    Preparing --> Validating
    Validating --> StartingCore
    StartingCore --> EstablishingTunnel: TUN / Mixed
    StartingCore --> Connecting: Proxy
    EstablishingTunnel --> Connecting
    Connecting --> Connected: health_check().is_ready()
    Connected --> Reconnecting: Health drop
    Reconnecting --> Preparing
    Connected --> Disconnecting
    Disconnecting --> Disconnected
    Preparing --> Error
    Validating --> Error
    StartingCore --> Error
    EstablishingTunnel --> Error
    Connecting --> Error
    Error --> Disconnected
```

## Mandatory Engineering Guarantees

1. **Single-flight Serialization:** An async `tokio::sync::Mutex` prevents overlapping `connect()` / `disconnect()` races.
2. **Real Readiness Gate:** Entering `Connected` requires `CoreAdapter::health_check()` confirming `process_alive && control_api_reachable && tunnel_ready`.
3. **Cancellation & Rollback:** `R3xEngine::cancel_pending()` triggers per-operation `CancellationToken`, stops any started child handle, and cleans temporary runtime directories.
