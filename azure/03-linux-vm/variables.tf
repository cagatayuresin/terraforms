variable "subscription_id" {
  description = "Azure subscription ID. Leave null to use the ARM_SUBSCRIPTION_ID env var."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "Resource group to create."
  type        = string
  default     = "rg-vm-demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
  default     = "vm-demo"
}

variable "vm_size" {
  description = "VM size (SKU). B-series are cheap, burstable, good for labs."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Admin username on the VM."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH PUBLIC key. Generate one with: ssh-keygen -t ed25519"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "allowed_ssh_cidr" {
  description = "Source CIDR allowed to SSH. Strongly recommend your own IP, e.g. 203.0.113.4/32."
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
