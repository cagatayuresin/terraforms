output "droplet_ip" {
  description = "Public IPv4 address of the droplet."
  value       = digitalocean_droplet.web.ipv4_address
}

output "ssh_command" {
  description = "Copy-paste to connect."
  value       = "ssh root@${digitalocean_droplet.web.ipv4_address}"
}

output "web_url" {
  description = "nginx page (give it ~1 min after apply)."
  value       = "http://${digitalocean_droplet.web.ipv4_address}"
}
