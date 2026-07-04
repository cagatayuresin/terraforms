variable "region" {
  description = "AWS region."
  type        = string
  default     = "eu-central-1"
}

variable "bucket_prefix" {
  description = "Prefix for the (globally-unique) bucket name; a random suffix is appended."
  type        = string
  default     = "tf-static-site"
}

variable "tags" {
  description = "Tags applied to all resources via default_tags."
  type        = map(string)
  default = {
    environment = "learning"
    project     = "terraforms"
    managed_by  = "terraform"
  }
}
