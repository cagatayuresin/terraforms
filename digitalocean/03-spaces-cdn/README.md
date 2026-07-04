# digitalocean / 03 — Spaces + CDN

Creates **Spaces** (S3-compatible object storage), uploads an object, and fronts
it with a **CDN** endpoint for cached edge delivery.

## What it creates

- A Spaces bucket `tf-spaces-demo-<random>` (public-read)
- An `index.html` object
- A CDN endpoint over the bucket

## Prerequisites

Two sets of credentials:

```bash
export DIGITALOCEAN_TOKEN="dop_v1_..."          # API token
export SPACES_ACCESS_KEY_ID="..."               # Spaces key (API → Spaces Keys)
export SPACES_SECRET_ACCESS_KEY="..."
```

## Run it

```bash
terraform init
terraform apply
# compare origin_url vs cdn_url in the outputs
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **Two credential types** — the API token manages DO resources; the Spaces
  key pair authenticates the S3-compatible data API. Same idea as AWS S3.
- **CDN vs origin** — the `cdn_url` is cached at edge locations for speed and
  offloads the bucket; `origin_url` hits the bucket directly. Great illustration
  of a content delivery network.
