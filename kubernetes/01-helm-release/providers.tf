# Both providers authenticate purely from your kubeconfig — no cloud creds here.
# `config_context` lets you target a specific context if your kubeconfig has
# several (leave null to use the current-context).

provider "kubernetes" {
  config_path    = pathexpand(var.kubeconfig_path)
  config_context = var.kube_context
}

provider "helm" {
  kubernetes {
    config_path    = pathexpand(var.kubeconfig_path)
    config_context = var.kube_context
  }
}
