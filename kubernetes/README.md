# kubernetes/

Terraform can manage what runs *inside* a cluster too, not just the cluster
itself. These examples use the
[`hashicorp/kubernetes`](https://registry.terraform.io/providers/hashicorp/kubernetes/latest)
and [`hashicorp/helm`](https://registry.terraform.io/providers/hashicorp/helm/latest)
providers against **any** cluster you can reach with a kubeconfig.

## Examples

| Example | What you learn |
|---|---|
| [`01-helm-release/`](01-helm-release/) | Create a namespace and install a Helm chart with Terraform |

## Prerequisites

- A working cluster and a kubeconfig. Anything works:
  - a local `kind` / `minikube` / Docker Desktop cluster (free), or
  - the DOKS cluster from [`../digitalocean/02-kubernetes/`](../digitalocean/02-kubernetes/)
- `kubectl` configured so that `kubectl get nodes` succeeds.

The provider reads your kubeconfig (default `~/.kube/config`). No cloud
credentials are needed here — auth is entirely via the kubeconfig.
