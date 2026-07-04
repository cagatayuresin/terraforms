output "namespace" {
  description = "Namespace the app was deployed into."
  value       = kubernetes_namespace.demo.metadata[0].name
}

output "release_status" {
  description = "Status of the Helm release."
  value       = helm_release.podinfo.status
}

output "port_forward_hint" {
  description = "Command to reach the app locally."
  value       = "kubectl -n ${var.namespace} port-forward svc/${var.release_name} 9898:9898  # then open http://localhost:9898"
}
