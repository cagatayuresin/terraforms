# Terraform core + provider version constraints.
# Pinning versions makes `terraform init` reproducible across machines.
terraform {
  required_version = ">= 1.5"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
