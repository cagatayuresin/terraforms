variable "subscription_id" {
  description = "Azure subscription ID. Leave null to use the ARM_SUBSCRIPTION_ID env var."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group to create."
  type        = string
  default     = "rg-storage-demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "storage_name_prefix" {
  description = "Prefix for the storage account name (a random suffix is added). Lowercase letters/numbers only, keep it short."
  type        = string
  default     = "sttfdemo"

  validation {
    condition     = can(regex("^[a-z0-9]{3,20}$", var.storage_name_prefix))
    error_message = "Prefix must be 3-20 lowercase letters/numbers (a 4-char suffix is appended, total <= 24)."
  }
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
