# Azure Storage (Blob). Storage account names must be GLOBALLY unique, 3-24
# chars, lowercase letters + numbers only. We append a random suffix so the
# name doesn't collide with anyone else's.

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# 4 random lowercase/number characters, e.g. "a7bk".
resource "random_string" "suffix" {
  length  = 4
  lower   = true
  upper   = false
  numeric = true
  special = false
}

# The storage account. Standard tier + LRS (locally-redundant) is the cheapest,
# most common choice for learning.
resource "azurerm_storage_account" "main" {
  name                     = "${var.storage_name_prefix}${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
  tags                     = var.tags
}

# A blob container is like a top-level "folder" (bucket) for blobs.
resource "azurerm_storage_container" "data" {
  name                  = "data"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private" # no anonymous public access
}

# Upload a tiny object to prove it works.
resource "azurerm_storage_blob" "hello" {
  name                   = "hello.txt"
  storage_account_name   = azurerm_storage_account.main.name
  storage_container_name = azurerm_storage_container.data.name
  type                   = "Block"
  source_content         = "Hello, Blob storage — uploaded by Terraform.\n"
}
