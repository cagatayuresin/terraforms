# Build a VPC from scratch:
#
#   VPC (10.0.0.0/16)
#     ├── Internet Gateway
#     ├── Public subnet  (10.0.1.0/24, AZ a) → route table → IGW  (internet access)
#     └── Private subnet (10.0.2.0/24, AZ b) → no internet route  (isolated)
#
# All of these resources are free. (A NAT Gateway to give the private subnet
# outbound internet WOULD cost money, so it's intentionally left out.)

# Discover which Availability Zones exist in the chosen region.
data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = "tf-demo-vpc" }
}

# The Internet Gateway is the VPC's door to the public internet.
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags   = { Name = "tf-demo-igw" }
}

# Public subnet: instances here can get a public IP.
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = { Name = "tf-demo-public" }
}

# Private subnet: no direct route to the internet.
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = { Name = "tf-demo-private" }
}

# A route table that sends all outbound traffic to the Internet Gateway.
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = { Name = "tf-demo-public-rt" }
}

# Associate the public route table with the public subnet — this is what makes
# the subnet actually "public".
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
