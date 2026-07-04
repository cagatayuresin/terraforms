# digitalocean / 01 — Droplet

Creates a **droplet** (VM) running Ubuntu + nginx, plus registers your SSH key.

## What it creates

- An SSH key entry
- One `s-1vcpu-1gb` droplet in `fra1`, nginx on port 80

## Run it

```bash
export DIGITALOCEAN_TOKEN="dop_v1_..."
terraform init
terraform apply
# open the web_url output, or ssh in with ssh_command
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **cloud-init** (`user_data`) bootstraps software on first boot, identical in
  spirit to the AWS EC2 and Azure VM examples — a portable pattern across clouds.
- The droplet references the SSH key resource, so Terraform creates the key
  first (implicit dependency).
