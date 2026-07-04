output "cluster_id" {
  description = "ID of the DOKS cluster."
  value       = digitalocean_kubernetes_cluster.main.id
}

output "cluster_endpoint" {
  description = "Kubernetes API server endpoint."
  value       = digitalocean_kubernetes_cluster.main.endpoint
}

output "kubernetes_version" {
  description = "The Kubernetes version that was provisioned."
  value       = digitalocean_kubernetes_cluster.main.version
}

# The full kubeconfig — sensitive. Write it to a file to use with kubectl:
#   terraform output -raw kubeconfig > kubeconfig.yaml
#   export KUBECONFIG=$PWD/kubeconfig.yaml
#   kubectl get nodes
output "kubeconfig" {
  description = "Raw kubeconfig for kubectl access."
  value       = digitalocean_kubernetes_cluster.main.kube_config[0].raw_config
  sensitive   = true
}
