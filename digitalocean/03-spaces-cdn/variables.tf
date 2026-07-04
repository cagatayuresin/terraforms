variable "do_token" {
  description = "DigitalOcean API token. Leave null to use the DIGITALOCEAN_TOKEN env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "spaces_access_id" {
  description = "Spaces access key ID. Leave null to use SPACES_ACCESS_KEY_ID env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "spaces_secret_key" {
  description = "Spaces secret key. Leave null to use SPACES_SECRET_ACCESS_KEY env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "bucket_prefix" {
  description = "Prefix for the (unique) bucket name; a random suffix is appended."
  type        = string
  default     = "tf-spaces-demo"
}

variable "region" {
  description = "Spaces region slug (fra1 = Frankfurt)."
  type        = string
  default     = "fra1"
}
