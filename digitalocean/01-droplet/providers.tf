# Reads the token from var.do_token, or from the DIGITALOCEAN_TOKEN env var when
# the variable is null (recommended — keeps the secret out of files).
provider "digitalocean" {
  token = var.do_token
}
