variable "do_token" {
  description = "DigitalOcean API token. Leave null to use the DIGITALOCEAN_TOKEN env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "cluster_name" {
  description = "Name of the Kubernetes cluster."
  type        = string
  default     = "tf-doks-demo"
}

variable "region" {
  description = "Datacenter region slug."
  type        = string
  default     = "fra1"
}

variable "node_size" {
  description = "Worker node size slug. s-1vcpu-2gb is the smallest supported for DOKS."
  type        = string
  default     = "s-1vcpu-2gb"
}

variable "node_count" {
  description = "Number of worker nodes."
  type        = number
  default     = 1
}
