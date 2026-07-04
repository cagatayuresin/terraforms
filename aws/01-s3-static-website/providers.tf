# The AWS provider. Credentials come from your environment (aws configure,
# env vars, or an instance role) — never hard-code them here.
#
# default_tags are applied to every taggable resource automatically, which is
# great for cost tracking and cleanup.
provider "aws" {
  region = var.region

  default_tags {
    tags = var.tags
  }
}
