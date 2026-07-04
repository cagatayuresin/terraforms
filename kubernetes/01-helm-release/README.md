# kubernetes / 01 — Helm release

Uses the Kubernetes + Helm providers to create a namespace and install the
**podinfo** demo chart onto an existing cluster. Shows that Terraform can manage
in-cluster workloads, not just infrastructure.

## What it creates

- Namespace `tf-demo`
- A `podinfo` Helm release (2 replicas) inside it

## Prerequisites

- A reachable cluster (`kubectl get nodes` works). Use a local
  `kind`/`minikube`/Docker Desktop cluster, or the
  [DOKS example](../../digitalocean/02-kubernetes/).

## Run it

```bash
terraform init
terraform apply

# reach the app:
kubectl -n tf-demo port-forward svc/podinfo 9898:9898
# open http://localhost:9898
```

Target a specific cluster/context without editing code:

```bash
terraform apply \
  -var="kubeconfig_path=./kubeconfig.yaml" \
  -var="kube_context=do-fra1-tf-doks-demo"
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **Provider composition** — the `helm` provider is configured with the same
  kubeconfig as the `kubernetes` provider, so both act on the same cluster.
- **`helm_release` `set` blocks** map directly to `helm install --set`.
- **Ordering** — the release references the namespace resource, so Terraform
  creates the namespace first and tears it down last.
- Because everything is authenticated via kubeconfig, this example is
  cloud-agnostic: it works on EKS, AKS, GKE, DOKS, or a laptop cluster.
