output "resource_group_id" {
  description = "The full Azure Resource ID of the group."
  value       = azurerm_resource_group.main.id
}

output "resource_group_name" {
  description = "The name of the created resource group."
  value       = azurerm_resource_group.main.name
}

output "location" {
  description = "The region the group lives in."
  value       = azurerm_resource_group.main.location
}
