# azure / 01 — Resource Group

The smallest possible Azure change: create one **Resource Group**. Free, fast,
and the foundation every other example builds on.

## What it creates

- One resource group in your chosen region, with governance tags.

## Run it

```bash
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

terraform init
terraform apply
```

Override anything via CLI:

```bash
terraform apply -var="location=northeurope" -var="resource_group_name=rg-my-lab"
```

## Clean up

```bash
terraform destroy
```

## AZ-900 note

A resource group is a **logical container** tied to a single region for its
*metadata* (the resources inside can be in other regions). It defines a
**lifecycle and access boundary** — RBAC and policies can be assigned at this
scope, and deleting the group deletes its contents.
