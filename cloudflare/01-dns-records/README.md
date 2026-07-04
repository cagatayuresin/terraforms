# cloudflare / 01 — DNS records

Manages A, CNAME, and TXT records for a domain (zone) you already own in
Cloudflare. **Free** and low-risk — a great real-world Terraform use case.

## Prerequisites

- A domain already added to your Cloudflare account (an active **zone**).
- A scoped API token with DNS edit permission:
  ```bash
  export CLOUDFLARE_API_TOKEN="..."
  ```

## What it creates

- `app.<domain>` — A record, **proxied** (orange cloud)
- `www.<domain>` — CNAME to the apex, **DNS-only** (grey cloud)
- `<domain>` — apex TXT record

## Run it

```bash
cp terraform.tfvars.example terraform.tfvars   # set your domain + IP
terraform init
terraform apply
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **`data.cloudflare_zone`** looks up the zone ID from the domain name, so you
  never hard-code opaque IDs.
- **Proxied vs DNS-only** — `proxied = true` (orange cloud) sends traffic through
  Cloudflare's network for CDN/DDoS/caching and hides your origin IP; while
  proxied, TTL is managed by Cloudflare. `proxied = false` (grey cloud) is plain
  DNS. This distinction is central to how Cloudflare works.
- Managing DNS as code means reviewable, versioned, repeatable changes — no more
  clicking around a dashboard.
