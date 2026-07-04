variable "region" {
  description = "AWS region."
  type        = string
  default     = "eu-central-1"
}

variable "instance_type" {
  description = "EC2 instance type. t3.micro / t2.micro are Free Tier-eligible."
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Source CIDR allowed to SSH. Use your own IP, e.g. 203.0.113.4/32."
  type        = string
  default     = "0.0.0.0/0"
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
