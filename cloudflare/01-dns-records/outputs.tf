output "zone_id" {
  description = "The resolved Cloudflare zone ID."
  value       = data.cloudflare_zone.main.id
}

output "app_record" {
  description = "The A record hostname."
  value       = cloudflare_record.app.hostname
}

output "www_record" {
  description = "The CNAME record hostname."
  value       = cloudflare_record.www.hostname
}
