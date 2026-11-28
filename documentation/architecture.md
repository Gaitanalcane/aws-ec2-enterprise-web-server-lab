# AWS EC2 Enterprise Lab — Architecture

## 1. Architecture Overview

This lab deploys a public-facing web server on Amazon EC2 inside a dedicated VPC.

The architecture demonstrates basic AWS networking, controlled administrative access, encrypted storage, automated instance initialization, and HTTP service validation.

**AWS Region:** `us-east-1`

## 2. Network Architecture

| Component | Configuration |
|---|---|
| VPC | `10.20.0.0/16` |
| Public subnet | `10.20.1.0/24` |
| Availability Zone | `us-east-1a` |
| Internet Gateway | Attached to the lab VPC |
| Route table | Local route + default route to Internet Gateway |
| Public IP assignment | Enabled for the public subnet |

### Network Diagram

```mermaid
flowchart TD
    Internet((Internet))
    IGW[Internet Gateway]
    RT[Public Route Table<br/>0.0.0.0/0 → IGW]
    SUBNET[Public Subnet<br/>10.20.1.0/24]
    SG[Security Group<br/>SSH: Administrator IP /32<br/>HTTP: 0.0.0.0/0]
    EC2[EC2 t3.micro<br/>Amazon Linux 2023]
    APACHE[Apache HTTP Server<br/>TCP Port 80]

    Internet --> IGW
    IGW --> RT
    RT --> SUBNET
    SUBNET --> SG
    SG --> EC2
    EC2 --> APACHE
```

## 3. Compute and Storage

| Component | Configuration |
|---|---|
| Compute service | Amazon EC2 |
| Instance type | `t3.micro` |
| Operating system | Amazon Linux 2023 |
| Web server | Apache HTTP Server |
| Root storage | 8 GiB |
| EBS volume type | `gp3` |
| EBS encryption | Enabled |

The instance uses an encrypted EBS root volume.

## 4. Security Configuration

### Security Group

| Protocol | Port | Source | Purpose |
|---|---:|---|---|
| TCP | 22 | Administrator public IP `/32` | SSH administration |
| TCP | 80 | `0.0.0.0/0` | Public HTTP access |

SSH is restricted to a single administrator IP address. HTTP is publicly accessible to allow visitors to reach the test web page.

No HTTPS listener is configured in this lab.

### Instance Security

- Instance Metadata Service Version 2 (IMDSv2) is required.
- EBS encryption is enabled.
- T3 CPU credit mode is set to Standard.
- No NAT Gateway or Load Balancer is deployed.

## 5. Application Initialization

The EC2 instance uses User Data to automate initial configuration.

The initialization script performs these actions:

1. Installs Apache using `dnf`.
2. Enables Apache at system startup.
3. Starts the Apache service.
4. Creates a basic HTML test page.

Script location: `scripts/user-data.sh`

## 6. Validation Results

The following checks were completed:

| Validation | Observed result |
|---|---|
| Operating system identification | Amazon Linux 2023 |
| Apache service | Active and enabled |
| Local HTTP request | `HTTP 200 OK` |
| Root filesystem | 8 GiB, approximately 22% used during inspection |
| Available memory | Approximately 628 MiB during inspection |
| CPU idle | Approximately 96.8% during inspection |
| Process inspection | Completed |
| Apache access and error logs | Inspected |

These are observations from one lab session, not production performance guarantees.

## 7. Traffic Flow

### Public web traffic

1. A visitor sends an HTTP request to the EC2 public IP.
2. The Internet Gateway provides the VPC's internet connectivity.
3. The public route table directs internet-bound traffic to the Internet Gateway.
4. The Security Group permits inbound TCP port 80.
5. Apache receives and responds to the request.

### Administrative traffic

1. The administrator connects using SSH.
2. The Security Group checks the source IP.
3. SSH is permitted only when the source matches the configured `/32` address.

## 8. Limitations and Future Improvements

This is an educational public-subnet deployment, not a production-ready architecture.

Potential improvements:

- HTTPS using a valid TLS certificate.
- CloudWatch metrics, logs, and alarms.
- Systems Manager Session Manager for administrative access without public SSH.
- Terraform infrastructure as code.
- Automated deployment through CI/CD.
- High availability across multiple Availability Zones.
- A private subnet architecture for internal workloads.

## 9. Cost and Resource Safety

- EC2 runtime is limited to the approved lab test window.
- EBS storage can continue generating charges after the instance is stopped.
- Public IPv4 charges must be reviewed separately.
- No NAT Gateway or Load Balancer is used.
- Resource termination and deletion require a separate review and approval.
