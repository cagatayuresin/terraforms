output "bucket_name" {
  description = "The generated Spaces bucket name."
  value       = digitalocean_spaces_bucket.main.name
}

output "origin_url" {
  description = "Direct object URL (from the bucket)."
  value       = "https://${digitalocean_spaces_bucket.main.bucket_domain_name}/index.html"
}

output "cdn_url" {
  description = "Same object served through the CDN edge cache."
  value       = "https://${digitalocean_cdn.main.endpoint}/index.html"
}
