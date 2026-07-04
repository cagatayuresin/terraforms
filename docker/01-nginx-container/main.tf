# A tiny "hello Terraform" project: pull an Nginx image and run it as a
# container, publishing it on a host port. Everything is local and free.

# Pull the image from Docker Hub. `keep_locally = true` means `destroy` will
# stop/remove the container but NOT delete the cached image from your machine.
resource "docker_image" "nginx" {
  name         = "nginx:${var.nginx_tag}"
  keep_locally = true
}

# Run a container from that image.
resource "docker_container" "web" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  # Map host_port -> 80 inside the container.
  ports {
    internal = 80
    external = var.host_port
  }

  # Restart policy, just like `docker run --restart`.
  restart = "unless-stopped"

  # Inject a one-line custom index page so you can see it's "yours".
  # This overrides Nginx's default welcome page.
  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = "<h1>Hello from Terraform 👋</h1><p>Container: ${var.container_name}</p>"
  }
}
