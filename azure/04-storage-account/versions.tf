terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    # Used to generate a globally-unique storage account name suffix.
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
