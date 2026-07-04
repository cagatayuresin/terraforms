# Host a static website out of an S3 bucket. Bucket names are GLOBALLY unique,
# so we suffix a random hex string.
#
# NOTE: this makes the bucket contents PUBLICLY readable — that's the point of a
# static website, but never put anything private in it.

resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "site" {
  bucket = "${var.bucket_prefix}-${random_id.suffix.hex}"
}

# Turn on static website hosting and set the entry / error pages.
resource "aws_s3_bucket_website_configuration" "site" {
  bucket = aws_s3_bucket.site.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# By default S3 blocks all public access. To serve a public website we must
# relax that so our public-read bucket policy is allowed to take effect.
resource "aws_s3_bucket_public_access_block" "site" {
  bucket = aws_s3_bucket.site.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Allow anyone to GET (read) objects — required for a public website.
resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.site.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.site.arn}/*"
    }]
  })

  # The policy will be rejected unless the public access block is relaxed first.
  depends_on = [aws_s3_bucket_public_access_block.site]
}

# Upload the two pages. content_type matters so browsers render HTML.
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.site.id
  key          = "index.html"
  content      = "<!doctype html><h1>Hello from S3 🪣</h1><p>Static site deployed with Terraform.</p>"
  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.site.id
  key          = "error.html"
  content      = "<!doctype html><h1>404</h1><p>Nothing here.</p>"
  content_type = "text/html"
}
