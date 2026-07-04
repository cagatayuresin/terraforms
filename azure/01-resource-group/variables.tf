variable "subscription_id" {
  description = "Azure subscription ID. Leave null to use the ARM_SUBSCRIPTION_ID env var."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Name of the resource group to create."
  type        = string
  default     = "rg-terraform-demo"
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
  default     = "westeurope"
}

variable "tags" {
  description = "Tags applied to the resource group (governance & cost tracking)."
  type        = map(string)
  default = {
    environment = "learning"
    project     = "terraforms"
    managed_by  = "terraform"
  }
}
