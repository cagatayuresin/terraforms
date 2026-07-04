variable "subscription_id" {
  description = "Azure subscription ID. Leave null to use the ARM_SUBSCRIPTION_ID env var."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group to create for the network."
  type        = string
  default     = "rg-network-demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "vnet_cidr" {
  description = "Address space for the virtual network."
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "Address range for the web subnet (must fit inside vnet_cidr)."
  type        = string
  default     = "10.10.1.0/24"
}

variable "allowed_ssh_cidr" {
  description = "Source CIDR allowed to reach SSH. Set to your own IP, e.g. 203.0.113.4/32. '*' means anywhere (not recommended)."
  type        = string
  default     = "*"
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default = {
    environment = "learning"
    project     = "terraforms"
    managed_by  = "terraform"
  }
}
