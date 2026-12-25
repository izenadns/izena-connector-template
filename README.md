# Izena DNS connector

A WASI connector with a sample zone and an HTTP health probe. To adapt it,
update the module path in `go.mod` and the command import, rename the command
under `cmd/`, and implement your provider and tests under `internal/`.

The optional directory and census reads must meet the shared
`connector.InventoryReader` contract. Preserve the same zone metadata
across lists and exact reads. Set `DNSSECDeferred` when signing requires
a separate read. Otherwise omit `Manifest.Inventory` and both dispatch
cases if the connector only supports ordinary reads.

For quota-bound providers, declare requests per second and burst capacity
in `Manifest.HTTP.DefaultRateLimit`. Leave it unset for the host default.
Izena coordinates the budget across replicas.

## Optional provider operations

The sample opts out of shared storage, transfer reporting and cache
maintenance. Enable `Description.SharedStorage` only for equivalent writable
routes with stable identifiers and immediate visibility. Keep node actions
on their selected endpoint.

Set `Description.Transfers` when the provider exposes direct transfer facts.
Return the same `connector.Transfer` on lists, inventory and exact zone reads.
Preserve the native kind. Report the full source address set and verified
scope, omitting facts that cannot be established. Reject ordinary edits on
known secondaries in both capabilities and live mutation checks. Creation
must never replace a zone. For secondaries verify the returned role and
complete set of normalized sources.

Enable `Manifest.ZoneCache` only for safe, repeatable whole-zone invalidation.
Obtain `CacheApex` from live zone data and `ZoneName` from exact RRset reads.
Validate the absolute apex again in `InvalidateZoneCache`, restrict the
provider HTTP route in `scopeHTTP` and test ambiguous or unsafe scopes.
Leave these fields empty where maintenance cannot be verified.

## Development

```sh
make test
make test-integration-fixtures
make build
```

`make build` writes the Wasm artifact and its `.sha256` file. Run
`make artifact-path` for the artifact path and `make help` for other commands.

## Shared tooling

Keep the Makefile, workflows and tool configuration identical across
connectors. Put fixture setup and version selection in `dev/test-integration.sh`
and optional provider commands in `dev/targets.mk`. The Makefile includes
that file when present.

From the template checkout, compare one or more local connector directories
with the shared files and Go version. For example, run
`./dev/check-core.sh ../izena-connector-powerdns ../izena-connector-cloudflare`.
Module paths, dependency lists, provider code, fixtures, documentation and
release history belong to each connector.

## License

[Apache License 2.0](LICENSE-TEMPLATE) applies to the template. You can choose
a license for your own changes while retaining the template's license and
notices when distributing its code.
