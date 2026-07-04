output "public_ip_address" {
  description = "Public IP of the VM."
  value       = azurerm_public_ip.main.ip_address
}

output "ssh_command" {
  description = "Copy-paste to connect."
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.main.ip_address}"
}

output "web_url" {
  description = "nginx page installed by cloud-init (give it ~1 min after apply)."
  value       = "http://${azurerm_public_ip.main.ip_address}"
}
