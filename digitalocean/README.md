# digitalocean/

DigitalOcean examples using the
[`digitalocean/digitalocean`](https://registry.terraform.io/providers/digitalocean/digitalocean/latest)
provider (v2.x). DigitalOcean's pricing is simple and predictable, which makes it
a friendly cloud for learning.

## Examples

| Example | Services | Idea |
|---|---|---|
| [`01-droplet/`](01-droplet/) | Droplet, SSH key | A basic Linux VM with nginx |
| [`02-kubernetes/`](02-kubernetes/) | DOKS (managed Kubernetes) | A real, managed k8s cluster |
| [`03-spaces-cdn/`](03-spaces-cdn/) | Spaces + CDN | S3-compatible object storage behind a CDN |

## Authentication

Create a **Personal Access Token** in the DigitalOcean console
(*API → Tokens → Generate New Token*, with read+write scope), then:

```bash
export DIGITALOCEAN_TOKEN="dop_v1_..."
```

The provider picks this up automatically. (You can also set `var.do_token`, but
env vars keep the secret out of files.)

**Spaces** (example 03) additionally needs an S3-style key pair
(*API → Spaces Keys*):

```bash
export SPACES_ACCESS_KEY_ID="..."
export SPACES_SECRET_ACCESS_KEY="..."
```

## 💸 Cost notes

- A basic **droplet** starts around a few USD/month, billed hourly.
- A **DOKS** cluster: the control plane is free, you pay for the worker nodes
  (and a load balancer if you create one).
- **Spaces** has a low monthly base price that includes some storage + transfer.

Everything is billed hourly — `terraform destroy` when you're done and you'll
only pay for the time it was up. Default region is `fra1` (Frankfurt).
