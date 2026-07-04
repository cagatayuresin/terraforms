# A managed Kubernetes cluster (DOKS). The control plane is managed (and free);
# you pay for the worker nodes in the node pool.
#
# 💸 Worker nodes bill hourly. Run `terraform destroy` when finished.

# Resolve the latest available Kubernetes version instead of hard-coding one.
data "digitalocean_kubernetes_versions" "main" {}

resource "digitalocean_kubernetes_cluster" "main" {
  name    = var.cluster_name
  region  = var.region
  version = data.digitalocean_kubernetes_versions.main.latest_version

  # Auto-upgrade patch versions during the maintenance window.
  auto_upgrade  = true
  surge_upgrade = true

  node_pool {
    name       = "default"
    size       = var.node_size
    node_count = var.node_count

    tags = ["terraform", "learning"]
  }

  tags = ["terraform", "learning"]
}
