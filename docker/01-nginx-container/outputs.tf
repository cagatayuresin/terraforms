output "container_id" {
  description = "The full ID of the running container."
  value       = docker_container.web.id
}

output "url" {
  description = "Open this in your browser to see the page."
  value       = "http://localhost:${var.host_port}"
}
