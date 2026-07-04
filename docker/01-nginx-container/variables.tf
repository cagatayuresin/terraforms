variable "docker_host" {
  description = "How Terraform reaches the local Docker Engine."
  type        = string
  default     = "unix:///var/run/docker.sock"
}

variable "nginx_tag" {
  description = "Nginx image tag to pull from Docker Hub."
  type        = string
  default     = "1.27-alpine"
}

variable "container_name" {
  description = "Name for the running container."
  type        = string
  default     = "tf-nginx-demo"
}

variable "host_port" {
  description = "Host port to publish the container's port 80 on."
  type        = number
  default     = 8080

  validation {
    condition     = var.host_port > 1024 && var.host_port < 65536
    error_message = "Use an unprivileged port between 1025 and 65535."
  }
}
