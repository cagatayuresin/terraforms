# azure / 04 — Storage Account (Blob)

Creates a **Storage Account**, a private **blob container**, and uploads a small
object. Introduces two important ideas: **globally-unique names** and
**sensitive outputs**.

## What it creates

- Resource group
- Storage account named `sttfdemo<random>` (Standard, LRS)
- Blob container `data` (private)
- `hello.txt` blob

## Run it

```bash
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

terraform init
terraform apply
```

The access key is marked `sensitive`, so it's hidden in normal output. Reveal it
only when needed:

```bash
terraform output -raw primary_access_key
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **`random_string`** — storage account names share a *global* namespace, so a
  random suffix avoids "name already taken" errors. A common real-world pattern.
- **`sensitive = true`** — keeps secrets (the access key) out of console logs.
- **Redundancy (AZ-900)** — `LRS` (locally redundant) is cheapest; `ZRS`, `GRS`,
  `GZRS` add zone/geo redundancy at higher cost. Change `account_replication_type`
  to explore.
