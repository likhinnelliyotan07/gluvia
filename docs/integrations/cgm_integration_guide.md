# CGM Integration Guide (placeholder)

## Architecture

```text
packages/integrations/cgm_integrations/
├── cgm_core/          provider-neutral contracts + registry
├── abbott_adapter/    placeholder Abbott (Libre) connector
├── dexcom_adapter/    placeholder Dexcom connector
└── medtronic_adapter/ placeholder Medtronic connector
```

- `CgmDeviceConnector` is the contract every vendor adapter implements
  (`connect`, `disconnect`, realtime stream, history fetch).
- `CgmCapabilities` advertises per-vendor feature support.
- `CgmAdapterRegistry`/`CgmAdapterFactory` resolve connectors by vendor id.
- The `cgm` feature package normalizes `CgmRawReading`s into domain
  `GlucoseReading`s via its data sources.

## Rules

1. No vendor SDK is assumed or imported — adapters are safe placeholders.
2. Vendor credentials are configured server-side, never in clients.
3. Readings are treated as data, not clinical guidance; thresholds in
   `GlucoseRange` are samples and must be made configurable.
4. Add a new vendor by implementing a connector package and registering it
   in the registry.
