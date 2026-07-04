output "bucket_name" {
  description = "The generated bucket name."
  value       = aws_s3_bucket.site.id
}

output "website_endpoint" {
  description = "Open this in your browser (HTTP)."
  value       = "http://${aws_s3_bucket_website_configuration.site.website_endpoint}"
}
