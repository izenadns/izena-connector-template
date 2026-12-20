# Izena DNS connector

A WASI connector with a sample zone and an HTTP health probe. To adapt it,
update the module path in `go.mod` and the command import, rename the command
under `cmd/`, and implement your provider and tests under `internal/`.

The example advertises both optional census operations. Keep
`Manifest.Inventory` enabled only if the catalog and zone reads meet the
shared `connector.InventoryReader` contract. Otherwise remove the flag and
both dispatch cases to use ordinary reads.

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
