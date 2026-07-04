variable "kubeconfig_path" {
  description = "Path to your kubeconfig file."
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "kubeconfig context to use. Leave null for the current-context."
  type        = string
  default     = null
}

variable "namespace" {
  description = "Namespace to create for the demo app."
  type        = string
  default     = "tf-demo"
}

variable "release_name" {
  description = "Helm release name."
  type        = string
  default     = "podinfo"
}

variable "chart_version" {
  description = "podinfo chart version to install. Leave null to use the latest."
  type        = string
  default     = null
}

variable "replica_count" {
  description = "Number of podinfo replicas."
  type        = number
  default     = 2
}
