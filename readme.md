# AWS EC2 Enterprise Web Server Lab

## Project Overview

This project demonstrates the deployment, configuration, security, and troubleshooting of an AWS EC2 web server using Amazon Linux 2023 and Apache HTTP Server.

The lab follows an enterprise-oriented approach, with particular attention to network segmentation, restricted administration, encrypted storage, system monitoring, and cost control.

## Architecture

- AWS Region: `us-east-1`
- VPC CIDR: `10.20.0.0/16`
- Public subnet: `10.20.1.0/24`
- Availability Zone: `us-east-1a`
- Internet Gateway: attached to the lab VPC
- Route table: local route and default route through the Internet Gateway
- Compute: EC2 `t3.micro`
- Operating System: Amazon Linux 2023
- Web Server: Apache HTTP Server
- Storage: 8 GiB encrypted gp3 EBS volume

## Security Configuration

- SSH access restricted to the administrator's public IP (`/32`).
- HTTP access allowed on TCP port 80.
- No unrestricted SSH access.
- IMDSv2 required (`HttpTokens=required`).
- EBS encryption enabled.
- CPU credit mode set to Standard.
- No NAT Gateway or Load Balancer deployed.

## Deployment

The EC2 instance was launched using the AWS CLI.

Automated instance initialization was performed through EC2 User Data:

- Install Apache using `dnf`.
- Enable Apache at system startup.
- Start the Apache service.
- Publish a basic HTML test page.

Configuration files:

- `scripts/user-data.sh`
- `scripts/ebs-mapping.json`

## Validation and Troubleshooting

The following checks were successfully performed on the instance:

| Test | Result |
|---|---|
| Amazon Linux identification (`uname -a`) | Passed |
| System uptime (`uptime`) | Passed |
| Memory inspection (`free -h`) | Passed |
| EBS filesystem inspection (`df -h`) | Passed |
| Apache service status | Active and enabled |
| Local HTTP request (`curl -I`) | HTTP 200 OK |
| Apache access log inspection | Completed |
| Apache error log inspection | Completed |
| Process inspection (`ps aux`) | Completed |
| CPU and memory inspection (`top`) | Completed |

### Observed System Resources

- RAM available during inspection: approximately 628 MiB.
- Root filesystem: 8 GiB, approximately 22% used.
- CPU idle during inspection: 96.8%.
- Apache returned HTTP `200 OK`.

These values are observations from the lab session, not performance guarantees.

## Project Structure

```text
aws-ec2-entreprise-lab/
|-- architecture/
|-- documentation/
|   `-- architecture.md
|-- evidence/
|-- scripts/
|   |-- ebs-mapping.json
|   `-- user-data.sh
|-- terraform/
`-- readme.md
```

## Cost Management

This lab uses a small EC2 instance and an 8 GiB gp3 volume.

Cost-control measures:

- Review estimated costs before deployment.
- Use a limited test window.
- Stop the EC2 instance after testing.
- Review EBS and public IPv4 charges separately.
- Do not create NAT Gateways or Load Balancers without a specific need.

Stopping an EC2 instance does not automatically eliminate EBS storage charges. Resource deletion requires a separate review and approval.

## Current Scope and Future Improvements

Completed:

- VPC and public subnet configuration.
- Internet Gateway and routing.
- Security Group configuration.
- EC2 deployment.
- Encrypted EBS configuration.
- Apache installation and validation.
- Linux resource and log inspection.

Future improvements:

- Add architecture diagrams and evidence screenshots.
- Add Terraform infrastructure definitions.
- Configure CloudWatch monitoring and alarms.
- Add HTTPS with a valid TLS certificate.
- Implement automated deployment through CI/CD.

## Disclaimer

This is an educational lab, not a production deployment.

No existing S3 buckets or unrelated AWS resources were modified as part of this project.

## Additional Project: Private Amazon RDS PostgreSQL with Terraform

### Overview

Designed and prepared a secure private Amazon RDS PostgreSQL architecture using Terraform, integrated with an existing enterprise VPC and EC2 environment.

This project demonstrates secure database networking, Infrastructure as Code, encryption, backup configuration, and cost-aware cloud architecture.

### Architecture Components

- Two private subnets across separate Availability Zones (`us-east-1a` and `us-east-1b`).
- Amazon RDS PostgreSQL 16.16.
- Instance class: `db.t4g.micro`.
- 20 GiB GP3 encrypted storage using the AWS-managed RDS KMS key.
- Storage autoscaling capped at 30 GiB.
- Private database connectivity (`publicly_accessible = false`).
- Security Group allowing PostgreSQL traffic (TCP 5432) only from the existing EC2 Security Group.
- No NAT Gateway or direct internet route for the private database subnets.
- Automated backups with 7-day retention.
- RDS deletion protection enabled.
- AWS Secrets Manager integration for master credentials.
- PostgreSQL TLS enforcement using the default RDS PostgreSQL parameter configuration (`rds.force_ssl`).

### Availability and Resilience

- The DB subnet group spans two Availability Zones.
- `multi_az = false`: the planned database instance is not configured for Multi-AZ high availability.
- Automated backups and deletion protection provide additional recovery safeguards.

### Infrastructure as Code

Terraform configuration is organized under `terraform/rds/`:

- `provider.tf`
- `variables.tf`
- `networking.tf`
- `security.tf`
- `rds.tf`
- `outputs.tf`

### Security Considerations

- Database is not publicly accessible.
- PostgreSQL access is restricted to the EC2 Security Group.
- Storage encryption is enabled using AWS KMS.
- Master credentials are managed through AWS Secrets Manager.
- No database password is exposed through Terraform outputs.
- Terraform state must be protected because it may contain sensitive infrastructure information.

### Validation

- Terraform formatting verified.
- Terraform configuration validated successfully.
- PostgreSQL engine and instance compatibility checked.
- Existing VPC subnet CIDRs checked for overlap.
- Availability Zones confirmed available in `us-east-1`.

### Cost Considerations

The planned configuration has an indicative estimated cost of approximately $14.38 per month when running continuously for 730 hours.

This estimate excludes taxes, data transfer, additional backup storage, and other usage-dependent charges.

The configuration has not been deployed because the estimated monthly cost exceeds the project's current $10 budget.

### Deployment Status

Terraform configuration prepared and validated locally.

**No RDS instance, DB subnet group, private subnet, or RDS Security Group has been deployed.**

Deployment requires a separate security review, updated cost estimate, and explicit authorization.

No billable AWS resources may be created without prior approval.
