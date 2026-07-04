# azure / 03 — Linux VM (IaaS)

Provisions a full Ubuntu **virtual machine** with its own network, a public IP,
and nginx installed via cloud-init. This is the **IaaS** side of the exam —
you manage the OS and what runs on it.

## What it creates

- Resource group, VNet, subnet, NSG (SSH + HTTP)
- Public IP + NIC
- Ubuntu 22.04 VM (`Standard_B1s` by default), nginx on port 80

## 💸 Cost

A running VM and a Standard public IP **cost money**. Defaults are small, but
always `terraform destroy` when finished.

## Prerequisites

- An SSH key pair. Create one if needed:
  ```bash
  ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519
  ```

## Run it

```bash
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

cp terraform.tfvars.example terraform.tfvars   # then edit it
terraform init
terraform apply

# outputs give you the ssh command and web URL
```

## Clean up

```bash
terraform destroy
```

## AZ-900 note

Compare this with [`05-app-service`](../05-app-service/): here **you** patch the
OS, install nginx, and secure SSH — more of the **shared responsibility** falls
on you. That is the defining trait of IaaS vs PaaS.
