# AWS RDS PostgreSQL – Private Network Design

## 1. Project Overview

This document describes the proposed private network architecture for deploying an Amazon RDS PostgreSQL database inside an existing AWS VPC.

The objective is to design a secure, highly available, and cost-conscious database network following AWS security best practices.

This is an architecture design exercise. No RDS database instance or additional AWS networking resources have been created as part of this phase.

## 2. Architecture Objectives

- Keep the database inaccessible from the public internet.
- Allow database access only from authorized application resources.
- Use private subnets across multiple Availability Zones.
- Restrict PostgreSQL traffic to TCP port 5432.
- Apply network segmentation and least-privilege security.
- Avoid unnecessary infrastructure costs.

## 3. Existing AWS Network

The existing AWS environment uses the following configuration:

| Component | Configuration |
|---|---|
| AWS Region | us-east-1 |
| VPC CIDR | 10.20.0.0/16 |
| VPC DNS Support | Enabled |
| VPC DNS Hostnames | Enabled |
| Existing Public Subnet | 10.20.1.0/24 |
| Public Subnet AZ | us-east-1a |
| Internet Gateway | Attached |
| EC2 Instance | Existing enterprise web server |

### Existing Network Design

The current VPC contains one public subnet hosting the existing EC2 web server.

The public subnet uses an Internet Gateway route for external connectivity.

The existing EC2 infrastructure will be preserved during this RDS network design exercise.

## 4. Proposed Private Subnet Design

Two private subnets are planned across separate Availability Zones.

| Subnet | CIDR Block | Availability Zone | Purpose |
|---|---|---|---|
| Private Subnet A | 10.20.10.0/24 | us-east-1a | RDS database networking |
| Private Subnet B | 10.20.20.0/24 | us-east-1b | RDS database networking |

### Design Considerations

- Both subnets belong to the existing VPC.
- The CIDR blocks do not overlap with the existing public subnet.
- Each subnet is located in a different Availability Zone.
- Public IP address assignment will not be enabled.
- These subnets are intended for private database connectivity.
- No private subnets have been created yet.

## 5. Private Routing Architecture

A dedicated route table will be associated with the two proposed private subnets.

### Planned Route Table

| Destination | Target | Purpose |
|---|---|---|
| 10.20.0.0/16 | local | Internal VPC communication |

### Routing Security

- No default route (0.0.0.0/0) to the Internet Gateway.
- No NAT Gateway will be deployed in this lab.
- Database subnets will remain isolated from direct internet routing.
- The existing public route table will remain unchanged.
- The existing EC2 network configuration will be preserved.

### Architecture Principle

The database tier should not require direct inbound internet connectivity.

Application-to-database communication will take place privately inside the VPC.

No private route table has been created yet.

## 6. RDS Security Group Design

A dedicated Security Group is planned for the future PostgreSQL database.

### Security Group Configuration

| Property | Planned Configuration |
|---|---|
| Security Group Name | aws-rds-postgres-private-sg |
| Description | Private PostgreSQL database access |
| VPC | Existing enterprise VPC |
| Database Engine | PostgreSQL |
| Database Port | TCP 5432 |

### Inbound Rules

| Protocol | Port | Source | Purpose |
|---|---|---|---|
| TCP | 5432 | EC2 Security Group | Authorized application access |

### Security Requirements

- Do not allow inbound traffic from 0.0.0.0/0.
- Do not expose PostgreSQL directly to the public internet.
- Reference the EC2 Security Group as the authorized traffic source.
- Apply the principle of least privilege.
- Keep the existing EC2 Security Group unchanged.

### Expected Traffic Flow

EC2 Web Server → RDS Security Group → PostgreSQL Database

Only resources associated with the authorized EC2 Security Group should be permitted to initiate PostgreSQL connections.

No RDS Security Group has been created yet.

## 7. RDS DB Subnet Group Design

A dedicated DB Subnet Group is planned for the future Amazon RDS PostgreSQL deployment.

### Planned Configuration

| Property | Planned Value |
|---|---|
| DB Subnet Group Name | aws-rds-private-subnet-group |
| VPC | Existing enterprise VPC |
| Subnet A | 10.20.10.0/24 |
| Availability Zone A | us-east-1a |
| Subnet B | 10.20.20.0/24 |
| Availability Zone B | us-east-1b |
| Database Engine | PostgreSQL |

### Design Requirements

- Include at least two subnets in different Availability Zones.
- Use only private subnets.
- Do not include the existing public subnet.
- Ensure the subnets belong to the same VPC.
- Keep the database publicly inaccessible.

### Availability Considerations

The DB Subnet Group provides subnet placement options across multiple Availability Zones.

A Multi-AZ deployment can later use this network design to improve database availability.

A DB Subnet Group alone does not activate Multi-AZ.

No DB Subnet Group has been created yet.

## 8. RDS Database Security Configuration

The future PostgreSQL database will follow AWS security best practices.

### Network Security

| Setting | Planned Configuration |
|---|---|
| Publicly Accessible | No |
| Database Port | 5432 |
| Network Placement | Private Subnets |
| Security Group | aws-rds-postgres-private-sg |
| Authorized Source | EC2 Security Group |

### Data Protection

| Security Control | Planned Configuration |
|---|---|
| Encryption at Rest | AWS KMS |
| Encryption in Transit | TLS |
| Automated Backups | Enabled |
| Backup Retention | 7 days |
| Deletion Protection | Enabled |

### Access Control

- Database access will be restricted to authorized application resources.
- Database credentials must not be stored in GitHub.
- IAM permissions should follow least privilege.
- Administrative access must be controlled and audited.
- Database connections should use encrypted transport.

### Operational Security

- Monitor database connections using Amazon CloudWatch.
- Monitor CPU utilization and storage capacity.
- Review database logs when troubleshooting.
- Configure appropriate alarms before production deployment.

These settings describe the intended configuration. No RDS database instance has been deployed.

## 9. Proposed Architecture Overview

The proposed architecture separates the public application tier from the private database tier.

### Logical Architecture

```text
                    INTERNET
                       |
                       v
                INTERNET GATEWAY
                       |
                       v
        +-----------------------------+
        |       AWS VPC               |
        |       10.20.0.0/16           |
        |                             |
        |  PUBLIC SUBNET               |
        |  10.20.1.0/24                |
        |                             |
        |  +----------------------+   |
        |  | EC2 Web Server       |   |
        |  | Apache / Linux       |   |
        |  +----------------------+   |
        |             |               |
        |             | TCP 5432      |
        |             v               |
        |  PRIVATE DATABASE TIER      |
        |                             |
        |  +----------------------+   |
        |  | Private Subnet A     |   |
        |  | 10.20.10.0/24        |   |
        |  | us-east-1a           |   |
        |  +----------------------+   |
        |                             |
        |  +----------------------+   |
        |  | Private Subnet B     |   |
        |  | 10.20.20.0/24        |   |
        |  | us-east-1b           |   |
        |  +----------------------+   |
        |                             |
        |  RDS PostgreSQL (planned)   |
        +-----------------------------+

       
```

## 10. Cost Management and Deployment Plan
This lab follows a cost-conscious approach.

### Cost Control Strategy

- No RDS database instance will be deployed during this design phase.
- No NAT Gateway will be created.
- Existing EC2 infrastructure will remain unchanged.
- No unnecessary paid AWS resources will be provisioned.
- AWS Budgets and CloudWatch billing alarms will be used to monitor spending.

### Planned Deployment Sequence

| Step | Resource | Status |
|---|---|---|
| 1 | Existing VPC | Verified |
| 2 | Existing EC2 Web Server | Preserved |
| 3 | Private Subnet A | Planned |
| 4 | Private Subnet B | Planned |
| 5 | Private Route Table | Planned |
| 6 | RDS Security Group | Planned |
| 7 | RDS DB Subnet Group | Planned |
| 8 | RDS PostgreSQL Instance | Not deployed |

### Deployment Approval

No new AWS networking resources or database instances will be created without explicit approval and a cost review.

### Final Objective

Build an enterprise-oriented private database architecture while protecting the existing AWS environment and avoiding unexpected charges.