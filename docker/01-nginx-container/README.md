# docker / 01 — Nginx container (start here)

The simplest possible Terraform project: no cloud account, no credit card, no
cost. It uses your **local Docker Engine** to pull an Nginx image and run a
container serving a custom page.

Perfect for learning the core Terraform loop — `init → plan → apply → destroy` —
before you touch a real cloud.

## What it creates

- A cached `nginx` Docker image
- A container named `tf-nginx-demo`, published on `http://localhost:8080`, with a
  custom `index.html`

## Prerequisites

- Docker Engine running locally (`docker ps` should work without `sudo`, or set
  `var.docker_host` accordingly)

## Run it

```bash
terraform init
terraform apply
# then open the printed URL, e.g. http://localhost:8080
```

Change the port or image without editing code:

```bash
terraform apply -var="host_port=9090" -var="nginx_tag=1.27"
```

## Clean up

```bash
terraform destroy
```

## Concepts introduced

- `required_providers` / version pinning (`versions.tf`)
- provider configuration (`providers.tf`)
- resources and **implicit dependencies** (`docker_container` references
  `docker_image.nginx.image_id`, so Terraform pulls the image first)
- input **variables** with a `validation` block
- **outputs**
