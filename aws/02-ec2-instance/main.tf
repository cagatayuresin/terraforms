# Launch a single EC2 instance running Amazon Linux 2023, with a web server
# installed at boot. To keep it simple we place it in your account's DEFAULT VPC.

# ---- Data sources: look up existing things instead of creating them ----

# The default VPC that every AWS account/region has.
data "aws_vpc" "default" {
  default = true
}

# Always resolve the LATEST Amazon Linux 2023 AMI for this region, rather than
# hard-coding an AMI id (which differs per region and goes stale).
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# ---- Security group: a virtual firewall for the instance ----
resource "aws_security_group" "web" {
  name        = "tf-ec2-web-sg"
  description = "Allow SSH from a chosen CIDR and HTTP from anywhere"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic (the default, made explicit).
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ---- The instance ----
resource "aws_instance" "web" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web.id]

  # Install a web server on first boot.
  user_data = <<-EOF
    #!/bin/bash
    dnf install -y httpd
    systemctl enable --now httpd
    echo "<h1>Hello from EC2 via Terraform</h1>" > /var/www/html/index.html
  EOF

  tags = {
    Name = "tf-ec2-web"
  }
}
