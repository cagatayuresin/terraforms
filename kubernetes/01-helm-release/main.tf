# Deploy an app onto an existing cluster: create a namespace, then install the
# "podinfo" Helm chart into it. podinfo is a tiny demo web app maintained by the
# community — perfect for testing.

# A dedicated namespace keeps the demo isolated and easy to clean up.
resource "kubernetes_namespace" "demo" {
  metadata {
    name = var.namespace
    labels = {
      managed-by = "terraform"
    }
  }
}

# Install the chart from its public Helm repository.
resource "helm_release" "podinfo" {
  name       = var.release_name
  repository = "https://stefanprodan.github.io/podinfo"
  chart      = "podinfo"
  version    = var.chart_version # null = latest
  namespace  = kubernetes_namespace.demo.metadata[0].name

  # Override chart values, just like `helm install --set ...`.
  set {
    name  = "replicaCount"
    value = var.replica_count
  }

  # Wait for the release's resources to become ready before marking success.
  wait    = true
  timeout = 300
}
