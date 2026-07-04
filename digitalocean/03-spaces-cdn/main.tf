# Spaces is DigitalOcean's S3-compatible object storage. We create a bucket,
# upload an object, and put a CDN in front of it for fast, cached delivery.

resource "random_id" "suffix" {
  byte_length = 4
}

# The bucket. "public-read" makes objects world-readable (needed to serve them
# publicly via the CDN). Bucket names are unique within a region.
resource "digitalocean_spaces_bucket" "main" {
  name   = "${var.bucket_prefix}-${random_id.suffix.hex}"
  region = var.region
  acl    = "public-read"
}

# Upload a sample object.
resource "digitalocean_spaces_bucket_object" "hello" {
  bucket       = digitalocean_spaces_bucket.main.name
  region       = digitalocean_spaces_bucket.main.region
  key          = "index.html"
  content      = "<!doctype html><h1>Hello from Spaces + CDN 🌍</h1>"
  content_type = "text/html"
  acl          = "public-read"
}

# A CDN endpoint that caches and serves the bucket's contents from edge locations.
resource "digitalocean_cdn" "main" {
  origin = digitalocean_spaces_bucket.main.bucket_domain_name
  ttl    = 3600
}
