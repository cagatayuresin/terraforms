output "app_name" {
  description = "Generated web app name."
  value       = azurerm_linux_web_app.main.name
}

output "app_url" {
  description = "Public HTTPS URL of the web app."
  value       = "https://${azurerm_linux_web_app.main.default_hostname}"
}
