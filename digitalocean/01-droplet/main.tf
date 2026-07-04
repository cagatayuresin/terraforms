# A "droplet" is DigitalOcean's name for a virtual machine. This creates one
# running Ubuntu with nginx installed at boot, reachable over the public internet.

# Register your SSH public key with DigitalOcean so you can log in.
resource "digitalocean_ssh_key" "main" {
  name       = "tf-demo-key"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "digitalocean_droplet" "web" {
  name     = var.droplet_name
  image    = var.image
  region   = var.region
  size     = var.size
  ssh_keys = [digitalocean_ssh_key.main.fingerprint]

  # cloud-init: install nginx on first boot.
  user_data = <<-EOF
    #cloud-config
    package_update: true
    packages:
      - nginx
    runcmd:
      - echo "<h1>Hello from a DigitalOcean droplet via Terraform</h1>" > /var/www/html/index.html
  EOF

  tags = ["terraform", "learning"]
}
