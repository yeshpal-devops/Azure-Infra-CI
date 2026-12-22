# Azure Infrastructure CI

**Microsoft Azure · Terraform · Azure DevOps · CI/CD · Network Security**

![Azure network infrastructure architecture](docs/engineering-architecture.svg)

[Engineering design notes](docs/engineering-notes.md) · [CI workflow](.github/workflows/verify.yml)

## Network topology

![Detailed default network topology](docs/network-topology.svg)

The diagram illustrates default sample CIDRs; real sandbox choices must be reviewed against existing networks and state.

## Engineering objective

A reusable Azure networking lab with a deterministic validation pipeline. The Terraform root links resource-group outputs to the VNet module instead of relying on hard-coded resource names. The network foundation intentionally includes no VM, public IP or deployed application.

| Layer | Implementation |
| --- | --- |
| IaC | Terraform root, AzureRM 4.57.x, reusable RG and VNet modules |
| Networking | Parameterized private VNet CIDR and workload subnet |
| Security | NSG association with explicit deny ingress; implicit outbound disabled |
| CI | GitHub Actions and opt-in Azure DevOps pipeline |
| Tests | Mock provider plan and invalid subscription input |
| Identity | Subscription input supplied externally; no service connection in CI |

## Structure

```text
environment/dev/          # Runnable root, variables, outputs, mock tests
modules/rg/               # Resource group
modules/vnet/             # VNet, workload subnet and associated NSG
.github/workflows/        # Validation workflow
azure-pipelines.yml       # Optional Azure DevOps validation definition
docs/                     # Architecture + design notes
SECURITY.md               # Security policy
```

## Validate locally without Azure credentials

Terraform 1.9.8+ (CI pins 1.10.5), with registry access for provider download.

```bash
terraform fmt -check -recursive
terraform -chdir=environment/dev init -backend=false -input=false
terraform -chdir=environment/dev validate
terraform -chdir=environment/dev test
```

Both CI definitions are validation-only and do not deploy or access remote state. Install the Terraform Installer extension when configuring Azure DevOps, and set a build-validation policy for Azure Repos (YAML PR triggers depend on repository provider). Review the actual GitHub Actions results.

## Sandbox plan (manual)

Use an approved Azure subscription and least-privilege identity. Do not reuse employer identifiers or production state. Confirm Azure resource-provider registration, region, CIDRs and expected charges before planning.

```bash
cd environment/dev
az login
az account set --subscription YOUR_SANDBOX_SUBSCRIPTION_ID
export TF_VAR_subscription_id="$(az account show --query id -o tsv)"
terraform init
terraform plan -input=false
```

No automatic apply is configured. Existing users must inspect any planned replacement because this revision parameterizes resource names and creates additional security resources. State stays local for this lab; bootstrap a separately protected remote backend before team use. The default-deny ingress and disabled implicit outbound are configuration controls, not a substitute for a complete egress and network policy design.

## Acceptance criteria and next steps

- CI verifies HCL, provider schema and mocked plan without using a real Azure subscription.
- A reviewed sandbox plan contains an RG, VNet, workload subnet and NSG association, not internet-facing workloads.
- Before production: secure backend with Entra access and locking, workload identity, central DNS/firewall, Private Link, diagnostics, approved rollback and cost governance.

Historical identifiers removed from the current code may remain in Git history; review their exposure. No live deployment is claimed. See [SECURITY.md](SECURITY.md).
