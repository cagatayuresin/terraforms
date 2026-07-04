# aws / 01 — S3 static website

Serves a two-page static site directly from an **S3 bucket**. A classic first
AWS project, cheap to run.

## What it creates

- An S3 bucket named `tf-static-site-<random>`
- Website configuration (index + error page)
- A public-read bucket policy
- `index.html` and `error.html` objects

## Run it

```bash
aws configure         # if you haven't already
terraform init
terraform apply
# open the website_endpoint output
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **Resource composition** — S3 features are now split across several resources
  (`aws_s3_bucket`, `_website_configuration`, `_public_access_block`,
  `_bucket_policy`, `_object`) instead of one giant block. This is the modern
  AWS provider style.
- **`depends_on`** — the bucket policy explicitly waits for the public-access
  block, because relaxing that block is a precondition for the policy to apply.
- **Public by design** — a static-site bucket is world-readable. The S3 website
  endpoint is HTTP only; put CloudFront in front of it for HTTPS + a CDN (a good
  next exercise).
