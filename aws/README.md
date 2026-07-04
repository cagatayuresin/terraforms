# aws/

Amazon Web Services examples using the
[`hashicorp/aws`](https://registry.terraform.io/providers/hashicorp/aws/latest)
provider (v5.x). They go from a static website up to raw networking.

## Examples

| Example | Services | Idea |
|---|---|---|
| [`01-s3-static-website/`](01-s3-static-website/) | S3 | Host a static site from a bucket |
| [`02-ec2-instance/`](02-ec2-instance/) | EC2, Security Group, AMI data source | Run a Linux server, install a web server via user-data |
| [`03-vpc-networking/`](03-vpc-networking/) | VPC, Subnets, IGW, Route Table | Build a network from scratch |

## Authentication

Any standard AWS credential source works. Simplest for learning:

```bash
aws configure          # stores an access key + secret + default region
aws sts get-caller-identity   # confirm you're authenticated
```

Or via environment variables:

```bash
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
export AWS_REGION="eu-central-1"
```

> Prefer an IAM user/role with least privilege for labs — never your root account.

## 💸 Cost & free tier notes

- **S3** and **VPC/subnets/IGW/route tables** are cheap or free for light use.
- **EC2** `t3.micro`/`t2.micro` is Free Tier-eligible (750 hrs/month for 12
  months on new accounts) — still, `terraform destroy` when done.
- **NAT Gateways** cost money by the hour; the VPC example deliberately avoids
  them.

Default region is `eu-central-1` (Frankfurt). Override with `-var="region=..."`.
