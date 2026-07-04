# aws / 02 — EC2 instance

Launches an **EC2** virtual server (Amazon Linux 2023) in your default VPC, with
a security group and a web server installed via user-data.

## What it creates

- Security group (SSH + HTTP)
- One `t3.micro` instance running httpd

## 💸 Cost

`t3.micro`/`t2.micro` is Free Tier-eligible on new accounts. Otherwise it's a
few cents/hour. `terraform destroy` when done.

## Run it

```bash
aws configure
terraform init
terraform apply
# open the web_url output after ~1 minute
```

Lock SSH to your IP:

```bash
terraform apply -var="allowed_ssh_cidr=$(curl -s ifconfig.me)/32"
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **Data sources** (`data "aws_ami"`, `data "aws_vpc"`) read existing/managed-by-AWS
  info instead of creating resources. Resolving the AMI dynamically means the
  code works in any region and never points at a stale image.
- **`user_data`** runs once at first boot — a simple way to bootstrap software.
- **Security groups** are stateful: allowing inbound automatically permits the
  matching return traffic.
