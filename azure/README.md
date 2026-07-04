# azure/

Microsoft Azure examples with an **AZ-900 (Azure Fundamentals)** study focus.
They walk up from the most basic building block (a resource group) to a small
PaaS web app, touching the core service categories the exam asks about.

Uses the [`hashicorp/azurerm`](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
provider (v4.x).

## Examples

| Example | Azure service | AZ-900 area |
|---|---|---|
| [`01-resource-group/`](01-resource-group/) | Resource Group | Core architecture — the basic unit of grouping & lifecycle |
| [`02-virtual-network/`](02-virtual-network/) | VNet, Subnet, NSG | Networking |
| [`03-linux-vm/`](03-linux-vm/) | Virtual Machine (+ Public IP, NIC) | Compute (IaaS) |
| [`04-storage-account/`](04-storage-account/) | Storage Account + Blob container | Storage |
| [`05-app-service/`](05-app-service/) | App Service (Linux Web App) | Compute (PaaS) |

## AZ-900 quick mapping

- **IaaS vs PaaS** — compare `03-linux-vm` (you manage the OS) with
  `05-app-service` (Azure manages the platform, you bring the code).
- **Shared responsibility** — the VM example is more *your* responsibility;
  the App Service example is more *Azure's*.
- **Cost management & governance** — every resource is **tagged** (`tags` map)
  so you can filter cost in the portal and clean up reliably. Tagging is a
  governance topic on the exam.
- **Regions & resource groups** — all resources live in one region and one
  resource group per example; deleting the group deletes everything in it.

## Authentication

These examples authenticate with the **Azure CLI** (simplest for learning):

```bash
az login
az account show                 # confirm the active subscription
az account set --subscription "<SUBSCRIPTION_ID_OR_NAME>"   # if you have several
```

Terraform needs to know the subscription. Either:

- set an environment variable (recommended):
  ```bash
  export ARM_SUBSCRIPTION_ID="<your-subscription-id>"
  ```
- or pass `-var="subscription_id=<your-subscription-id>"` / put it in
  `terraform.tfvars`.

## 💸 Cost & free tier notes

- A **resource group**, **VNet/subnet**, and **NSG** are free — start with those.
- A **VM** and a **Public IP** cost money while running. The example defaults to a
  small burstable size; still, run `terraform destroy` when done.
- **App Service** defaults to the **F1 Free** tier in this repo.
- New accounts get an [Azure free account](https://azure.microsoft.com/free/)
  with credits — great for AZ-900 practice.

> Always `terraform destroy`. The cheapest resource is the one that isn't running.
