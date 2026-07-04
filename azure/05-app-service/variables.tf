variable "subscription_id" {
  description = "Azure subscription ID. Leave null to use the ARM_SUBSCRIPTION_ID env var."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group to create."
  type        = string
  default     = "rg-appservice-demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "sku_name" {
  description = "App Service Plan SKU. F1 = Free (default), B1 = Basic (paid, enables containers/always-on)."
  type        = string
  default     = "F1"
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
