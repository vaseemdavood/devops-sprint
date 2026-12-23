# Multi-Tier AWS Infrastructure via AWS CLI (Dubai Portal Lab)

Provisioned a secure, multi-tier web and database architecture in AWS (`eu-north-1`) entirely through the **AWS CLI** from Ubuntu WSL, focusing on network isolation and least-privilege security groups.

## Architecture Overview
- **Custom VPC (`10.0.0.0/16`)**: Segmented into a Public Subnet (`eu-north-1a`) and two Private Subnets (`eu-north-1a`, `eu-north-1b`) across two Availability Zones.
- **Public Routing**: Attached Internet Gateway and dedicated Public Route Table (`0.0.0.0/0 -> IGW`) associated only with the public subnet.
- **Security Group Chaining**:
  - `tariq-web-sg`: HTTP (`80`) open publicly; SSH (`22`) restricted to my IP (`/32`).
  - `tariq-db-sg`: MySQL (`3306`) restricted **exclusively** to traffic from `tariq-web-sg`.
- **Compute**: Amazon Linux 2023 EC2 (`t3.micro`) bootstrapped via User Data to serve Nginx.
- **Database**: Private RDS MySQL 8.4 (`db.t3.micro`) with `--no-publicly-accessible` enabled.
- **Storage**: Private S3 bucket with Block Public Access, SSE-S3 encryption, and versioning enabled.

## Verification & Evidence
1. `screenshots/01-vpc-resource-map.png` — VPC Resource Map showing isolated private subnets.
2. `screenshots/02-db-sg-chaining.png` — Inbound rule on `tariq-db-sg` referencing `tariq-web-sg`.
3. `screenshots/03-ec2-nginx-live.png` — Browser confirming Nginx live on EC2 public IP.
4. `screenshots/04-rds-private-mysql.png` — RDS status `Available` with `Publicly accessible: No`.
5. `screenshots/05-s3-private-bucket.png` — S3 bucket with all 4 Block Public Access settings enabled.
6. `screenshots/06-ec2-to-rds-connected.png` — Successful MySQL connection (`SHOW DATABASES;`) from EC2 over port `3306`.

## Teardown
All billable and non-billable resources (RDS, S3, EC2, Security Groups, Subnets, Route Table, IGW, VPC) are deleted in reverse dependency order after verification to prevent ongoing charges.
