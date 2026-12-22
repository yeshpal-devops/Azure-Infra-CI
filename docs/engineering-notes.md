# Azure Network Infrastructure CI — engineering design

![Reference architecture](engineering-architecture.svg)

![Detailed default network topology](network-topology.svg)

## Design and scope

The root composes the RG and VNet modules with output-to-input references to establish resource ordering.

## Security boundaries

No VM or public IP exists; Azure default outbound access is disabled and an NSG is associated with the workload subnet.

Provider receives a sandbox subscription through variable injection. CI does not need Azure credentials.

## Verification and failure behavior

Mock-provider tests validate IPv4 configuration and network security properties.

Review the README and CI results for reproducible commands. Do not present a passing static or mock test as evidence of production deployment or live control effectiveness.

## Production evolution

For shared use, bootstrap a separate remote state backend, add workload identity, flow diagnostics and an approved egress strategy.
