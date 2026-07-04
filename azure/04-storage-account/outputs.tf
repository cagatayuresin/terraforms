output "storage_account_name" {
  description = "The globally-unique storage account name that was generated."
  value       = azurerm_storage_account.main.name
}

output "primary_blob_endpoint" {
  description = "Base URL for blob access."
  value       = azurerm_storage_account.main.primary_blob_endpoint
}

output "blob_url" {
  description = "URL of the uploaded object (private — needs auth to download)."
  value       = azurerm_storage_blob.hello.url
}

output "primary_access_key" {
  description = "Primary access key (secret)."
  value       = azurerm_storage_account.main.primary_access_key
  sensitive   = true
}
