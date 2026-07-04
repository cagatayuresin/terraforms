# digitalocean / 02 — Managed Kubernetes (DOKS)

Provisions a real, managed **Kubernetes** cluster. The control plane is managed
by DigitalOcean; you pay only for the worker node(s).

## What it creates

- A DOKS cluster (`tf-doks-demo`) in `fra1`, latest k8s version
- A node pool with one `s-1vcpu-2gb` worker

## 💸 Cost

Worker nodes bill hourly. One small node is inexpensive, but **destroy it when
you're done**.

## Run it

```bash
export DIGITALOCEAN_TOKEN="dop_v1_..."
terraform init
terraform apply

# Grab the kubeconfig and talk to the cluster:
terraform output -raw kubeconfig > kubeconfig.yaml
export KUBECONFIG=$PWD/kubeconfig.yaml
kubectl get nodes
```

## Clean up

```bash
terraform destroy
rm -f kubeconfig.yaml
```

## Things worth noticing

- **`data.digitalocean_kubernetes_versions`** resolves the newest supported k8s
  version at plan time — no stale hard-coded versions.
- **`auto_upgrade` / `surge_upgrade`** show cluster lifecycle options you'd tune
  in production.
- The **kubeconfig output is `sensitive`** and contains cluster credentials —
  handle it like a password. Write it outside the repo (or delete `kubeconfig.yaml`
  after use); don't commit it.
- Pairs naturally with [`../../kubernetes/`](../../kubernetes/): point that
  example's kubeconfig at this cluster to deploy a Helm release onto it.
