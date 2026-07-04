variable "do_token" {
  description = "DigitalOcean API token. Leave null to use the DIGITALOCEAN_TOKEN env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "ssh_public_key_path" {
  description = "Path to your SSH PUBLIC key."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "droplet_name" {
  description = "Name for the droplet."
  type        = string
  default     = "tf-web"
}

variable "image" {
  description = "OS image slug. See: doctl compute image list-distribution"
  type        = string
  default     = "ubuntu-24-04-x64"
}

variable "region" {
  description = "Datacenter region slug (fra1 = Frankfurt)."
  type        = string
  default     = "fra1"
}

variable "size" {
  description = "Droplet size slug. s-1vcpu-1gb is the cheapest."
  type        = string
  default     = "s-1vcpu-1gb"
}
