terraform {
  required_version = ">= 1.5"

  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
      # v4.x — see the folder README for a note on the v5 rewrite.
      version = "~> 4.0"
    }
  }
}
