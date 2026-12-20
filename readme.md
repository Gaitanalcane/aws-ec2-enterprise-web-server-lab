# AWS & DevOps Engineering Portfolio

## About This Repository

This repository documents practical Cloud, AWS, Linux, Infrastructure as Code, containerization, and DevOps engineering projects.

The projects focus on enterprise-oriented architecture, security, automation, troubleshooting, infrastructure reliability, and cloud cost management.

The goal is to demonstrate practical engineering skills through hands-on laboratories, documented configurations, validation results, and reproducible technical workflows.

**Primary technologies:** AWS, Terraform, Linux, Docker, Jenkins, Java, Maven, SonarQube, Prometheus, and Grafana.

---

# Project Portfolio

## 1. AWS EC2 Enterprise Web Server Lab

**Status: Deployed and validated**

An enterprise-oriented AWS infrastructure laboratory demonstrating EC2 provisioning, network configuration, security hardening, Linux administration, and Apache web server deployment.

### Architecture

| Component | Configuration |
| --- | --- |
| AWS Region | us-east-1 |
| VPC | 10.20.0.0/16 |
| Public Subnet | 10.20.1.0/24 |
| Availability Zone | us-east-1a |
| Compute | EC2 t3.micro |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache HTTP Server |
| Storage | 8 GiB encrypted gp3 EBS |

### Security Implementation

- SSH restricted to the administrator's public IP (/32).
- HTTP access on TCP port 80.
- IMDSv2 required.
- Encrypted EBS storage.
- No unrestricted SSH access.
- No NAT Gateway or Load Balancer deployed.

### Validation

| Test | Result |
| --- | --- |
| Linux system identification | Passed |
| Memory and disk inspection | Passed |
| Apache service | Active |
| Local HTTP validation | HTTP 200 OK |
| Apache access logs | Inspected |
| Apache error logs | Inspected |
| CPU and process inspection | Completed |

### Cost Management

- Small EC2 instance.
- Limited test window.
- EC2 stopped after testing.
- EBS storage and public IPv4 costs reviewed separately.
- No unnecessary NAT Gateway or Load Balancer.

**Technical skills demonstrated:** AWS EC2, VPC, networking, IAM-related security practices, Linux administration, Apache, EBS encryption, AWS CLI, and troubleshooting.

---

## 2. Enterprise CI/CD Pipeline with Jenkins, Docker and SonarQube

**Status: Successfully validated — Jenkins Build #11**

A local enterprise-style CI/CD pipeline demonstrating automated Java builds, unit testing, code quality enforcement, artifact management, Docker image construction, and container testing.

### Architecture

```text
              GitHub Repository
                     |
                     v
             Jenkins Controller
                     |
                     v
                Checkout
                     |
                     v
             Maven Build & Test
                JUnit + JaCoCo
                     |
                     v
             SonarQube Analysis
                     |
                     v
                Quality Gate
                     |
                     v
             Package Verification
                     |
                  STASH
                     |
                     v
             Jenkins Docker Agent
                     |
                  UNSTASH
                     |
                     v
                  Docker CLI
                     |
                  TLS 2376
                     |
                     v
            Docker Engine Rootless
                     |
                     v
                Docker Build
                     |
                     v
              Docker Container
                     |
                     v
                 Smoke Test
                     |
                     v
                  SUCCESS
```

### Technology Stack

| Technology | Purpose |
| --- | --- |
| Jenkins | CI/CD orchestration |
| Jenkins Inbound Agent | Dedicated build execution |
| Docker 29.10.2 | Containerization |
| Docker Rootless | Dedicated container engine |
| Docker TLS | Protected API communication |
| Java 21 | Application runtime |
| Maven 3.10.2 | Build automation |
| JUnit 5 | Automated unit testing |
| JaCoCo 0.8.14 | Code coverage |
| SonarQube Community | Static code analysis |
| PostgreSQL 16 | SonarQube database |
| GitHub | Source code management |

### Jenkins Pipeline

The pipeline contains six main stages:

1. GitHub Checkout.
2. Maven Build, JUnit Testing and JaCoCo Coverage.
3. SonarQube Analysis.
4. Quality Gate Enforcement.
5. Package Verification and Artifact Transfer.
6. Docker Build and Smoke Test.

### Docker Agent Security

- Dedicated Jenkins Docker Agent.
- Java 21 and Docker CLI 29.10.2.
- Non-root Jenkins user.
- Docker Rootless Engine.
- TLS-protected Docker communication.
- No direct host Docker socket mounted into the Jenkins Controller.
- Private Docker networking.

The rootless engine currently reports `CgroupDriver=none`. Additional resource-control configuration and security hardening are required before production use.

### Latest Successful Validation

| Metric | Result |
| --- | --- |
| Jenkins Job | enterprise-cicd-pipeline |
| Build Number | #11 |
| Git Revision | d144012 |
| Maven Build | SUCCESS |
| SonarQube Analysis | SUCCESS |
| Quality Gate | OK |
| Docker Image Build | SUCCESS |
| Docker Smoke Test | PASSED |
| Final Pipeline | SUCCESS |

Generated Docker image:

```text
enterprise-cicd-app:build-11
```

Application validation:

```text
Hello from our Enterprise CI/CD Pipeline!
```

**Technical skills demonstrated:** Jenkins Declarative Pipeline, multi-agent architecture, Maven, Java, JUnit, JaCoCo, SonarQube, Docker, TLS, Linux, Git, container security, and CI/CD troubleshooting.

Detailed documentation: [Jenkins CI/CD Lab](labs/jenkins-lab/readme.md)

---

## 3. Private Amazon RDS PostgreSQL with Terraform

**Status: Terraform configuration prepared and validated locally — Not deployed**

A secure private database architecture designed using Terraform and integrated with the existing AWS VPC environment.

### Planned Architecture

| Component | Configuration |
| --- | --- |
| Database Engine | PostgreSQL 16.16 |
| Instance Class | db.t4g.micro |
| Storage | 20 GiB encrypted gp3 |
| Maximum Storage | 30 GiB |
| Public Accessibility | Disabled |
| Private Subnets | Two Availability Zones |
| Backup Retention | 7 days |
| Deletion Protection | Enabled |
| Multi-AZ | Disabled |

### Security Design

- Private database connectivity.
- No public database endpoint.
- PostgreSQL access restricted to the existing EC2 Security Group.
- AWS KMS encryption.
- AWS Secrets Manager for database credentials.
- PostgreSQL TLS enforcement.
- Protected Terraform state.

### Infrastructure as Code

Configuration files are organized under:

```text
terraform/rds/
├── provider.tf
├── variables.tf
├── networking.tf
├── security.tf
├── rds.tf
└── outputs.tf
```

### Validation

- Terraform formatting verified.
- Terraform configuration validated.
- PostgreSQL engine compatibility checked.
- Existing VPC subnet CIDRs checked for overlap.
- Availability Zones verified.

### Cost Management

Estimated continuous operating cost:

**Approximately $14.38/month**, excluding taxes and usage-dependent costs.

The estimated amount exceeds the laboratory's $10 monthly RDS budget.

**No RDS instance, database subnet group, private database subnets, or RDS Security Group has been deployed.**

Deployment requires a new cost estimate, security review, and explicit approval.

**Technical skills demonstrated:** Terraform, AWS RDS, PostgreSQL, VPC networking, security groups, KMS encryption, Secrets Manager, backups, and cost-aware architecture.

---

# Repository Structure

```text
aws-ec2-enterprise-web-server-lab/
│
├── architecture/
│
├── documentation/
│
├── evidence/
│
├── scripts/
│
├── labs/
│   └── jenkins-lab/
│       ├── Dockerfile
│       ├── Jenkinsfile
│       ├── README.md
│       ├── docker-agent/
│       │   └── Dockerfile
│       ├── pom.xml
│       └── src/
│
├── terraform/
│   └── rds/
│
├── .gitignore
└── readme.md
```

# Engineering Principles

The projects in this repository follow several engineering principles:

- Security-first architecture.
- Infrastructure as Code.
- Automated testing and validation.
- Least-privilege access where applicable.
- Containerization and automation.
- Infrastructure cost awareness.
- Technical documentation and reproducibility.
- Validation before deployment.
- Protection of credentials and sensitive configuration.

# Future Engineering Roadmap

Planned improvements include:

- Prometheus and Grafana monitoring integration.
- Docker BuildKit and Buildx.
- Container vulnerability scanning.
- CI/CD image publishing to a container registry.
- AWS CloudWatch monitoring and alarms.
- HTTPS implementation.
- Automated deployment pipelines.
- Dedicated Jenkins build agents.
- Production-oriented container and infrastructure security hardening.

# Disclaimer

This repository contains educational and practical engineering laboratories. Not every architecture documented here has been deployed to AWS.

The Jenkins CI/CD laboratory runs locally using Docker Desktop and WSL2.

The RDS architecture remains a validated Terraform design and has not been deployed.

No AWS billable resource should be created without prior cost estimation and explicit authorization.

---

**Portfolio Focus: AWS Cloud Engineering | DevOps | CI/CD | Infrastructure as Code | Docker | Linux Security**.
