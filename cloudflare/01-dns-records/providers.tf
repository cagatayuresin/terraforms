# Reads the token from var.cloudflare_api_token, or from the CLOUDFLARE_API_TOKEN
# env var when the variable is null (recommended).
provider "cloudflare" {
  api_token = var.cloudflare_api_token
}
