variable "cloudflare_api_token" {
  description = "Cloudflare API token. Leave null to use the CLOUDFLARE_API_TOKEN env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "domain" {
  description = "The domain (zone) you manage in Cloudflare, e.g. example.com"
  type        = string
}

variable "app_ip" {
  description = "IP address the app.<domain> A record points to."
  type        = string
  default     = "203.0.113.10" # RFC 5737 documentation IP — replace with yours
}

variable "txt_verification" {
  description = "Value for the apex TXT record."
  type        = string
  default     = "terraform-managed"
}
