# Spaces uses an S3-compatible API, so it needs a separate access key pair in
# ADDITION to the API token. Leave the variables null to read them from the
# SPACES_ACCESS_KEY_ID / SPACES_SECRET_ACCESS_KEY env vars.
provider "digitalocean" {
  token             = var.do_token
  spaces_access_id  = var.spaces_access_id
  spaces_secret_key = var.spaces_secret_key
}
