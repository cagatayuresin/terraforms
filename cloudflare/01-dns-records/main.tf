# Manage DNS records for a domain (zone) you already own in Cloudflare.
# This does NOT buy or register a domain — the zone must already exist.

# Look up the zone by domain name to get its ID.
data "cloudflare_zone" "main" {
  name = var.domain
}

# An A record pointing a subdomain at an IP address.
# proxied = true routes traffic THROUGH Cloudflare (the "orange cloud":
# CDN, caching, DDoS protection, hides the origin IP).
resource "cloudflare_record" "app" {
  zone_id = data.cloudflare_zone.main.id
  name    = "app" # -> app.<domain>
  type    = "A"
  value   = var.app_ip
  ttl     = 1 # 1 = "automatic"; TTL is ignored while proxied
  proxied = true
  comment = "Managed by Terraform"
}

# A CNAME aliasing www -> the apex domain. DNS-only here (grey cloud):
# proxied = false means Cloudflare just answers DNS, no proxying.
resource "cloudflare_record" "www" {
  zone_id = data.cloudflare_zone.main.id
  name    = "www"
  type    = "CNAME"
  value   = var.domain
  ttl     = 3600
  proxied = false
  comment = "Managed by Terraform"
}

# A TXT record — commonly used for domain verification or SPF.
resource "cloudflare_record" "verify" {
  zone_id = data.cloudflare_zone.main.id
  name    = "@" # the apex/root of the domain
  type    = "TXT"
  value   = var.txt_verification
  ttl     = 3600
  comment = "Managed by Terraform"
}
