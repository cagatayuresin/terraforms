# aws / 03 — VPC networking

Builds a **VPC** by hand: internet gateway, a public subnet (with an internet
route) and a private subnet (isolated). This is the "under the hood" version of
what higher-level tools/modules do for you. **Free** to run.

## What it creates

- VPC `10.0.0.0/16`
- Internet gateway
- Public subnet `10.0.1.0/24` + route table → IGW
- Private subnet `10.0.2.0/24` (no internet route)

## Run it

```bash
aws configure
terraform init
terraform apply
```

## Clean up

```bash
terraform destroy
```

## Things worth noticing

- **What makes a subnet "public"** is not a checkbox — it's a **route** to an
  internet gateway plus a public IP. The private subnet omits that route, so
  it's isolated.
- **`data.aws_availability_zones`** spreads the two subnets across different AZs
  for resilience, without hard-coding AZ names.
- **NAT Gateway** (for private-subnet *outbound* internet) is skipped on purpose
  — it bills per hour. Adding one is a natural next exercise.
