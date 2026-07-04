# azure / 02 — Virtual Network (VNet + Subnet + NSG)

Builds a small but complete private network: a VNet, a subnet inside it, and a
Network Security Group (firewall) allowing SSH + HTTP. **All of these are free**,
so it's a safe example to experiment with.

## What it creates

- Resource group
- Virtual network `10.10.0.0/16`
- Subnet `snet-web` `10.10.1.0/24`
- NSG `nsg-web` (allow inbound 22 + 80), associated to the subnet

## Run it

```bash
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

terraform init
terraform apply
```

Lock SSH down to your own IP:

```bash
terraform apply -var="allowed_ssh_cidr=$(curl -s ifconfig.me)/32"
```

## Clean up

```bash
terraform destroy
```

## AZ-900 note

A **VNet** is your isolated network in Azure; **subnets** segment it; a **NSG**
is a stateful firewall of prioritized allow/deny rules (lower priority number
wins). This is the networking foundation the compute examples plug into.
