# AWS Infrastructure Automation using Terraform & GitHub Actions

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using **Terraform and GitHub Actions** to provision and manage AWS infrastructure through automated CI/CD pipelines.

The project uses **GitHub OpenID Connect (OIDC)** for secure authentication between GitHub Actions and AWS, eliminating the need to store long-lived AWS access keys in GitHub Secrets.

The infrastructure is organized into reusable Terraform modules and separate environment configurations.

## Architecture

The project provisions and manages the following AWS services:

- Amazon VPC
- Public and Private Subnets
- Internet Gateway (IGW)
- NAT Gateway
- Route Tables
- Security Groups
- Amazon S3
- Amazon CloudFront
- AWS Certificate Manager (ACM)
- Amazon Route 53
- AWS IAM Roles and GitHub OIDC Provider

## Architecture Diagram

```text
                    Developer
                        |
                        v
                 GitHub Repository
                        |
                        v
                 GitHub Actions
                        |
                        v
                  GitHub OIDC
                        |
                        v
                 AWS IAM Roles
                        |
                        v
                    Terraform
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       Amazon VPC    ACM Certificate  Route 53
          |                           |
     +----+----+                      |
     |         |                      |
  Public    Private                   |
  Subnets   Subnets                   |
     |         |                      |
    IGW       NAT                     |
     |         |                      |
     +---------+----------------------+
                        |
                        v
              Frontend Infrastructure
                        |
                 +------+------+
                 |             |
                 v             v
              Amazon S3    CloudFront
                 |             |
                 +------+------+
                        |
                        v
                 Hosted Website
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| GitHub Actions | CI/CD automation |
| GitHub OIDC | Secure AWS authentication |
| AWS IAM | Access management |
| Amazon VPC | Network infrastructure |
| Amazon S3 | Static website storage |
| CloudFront | Content Delivery Network |
| ACM | SSL/TLS certificates |
| Route 53 | DNS management |
| Git | Version control |

## Repository Structure

```text
aws-terraform-github-actions-1/
│
├── .github/
│   └── workflows/
│       ├── dev-network-vpc.yml
│       ├── dev-global-acm.yml
│       ├── dns-r53.yml
│       └── dev-frontend-infra.yml
│
├── Environment/
│   │
│   ├── Network/
│   │   └── VPC/
│   │       └── dev/
│   │           ├── backend.tf
│   │           ├── main.tf
│   │           ├── provider.tf
│   │           ├── variables.tf
│   │           ├── outputs.tf
│   │           └── terraform.tfvars
│   │
│   ├── Security/
│   │   └── github-oidc/
│   │       └── dev/
│   │           ├── backend.tf
│   │           ├── main.tf
│   │           ├── provider.tf
│   │           ├── versions.tf
│   │           ├── variables.tf
│   │           ├── outputs.tf
│   │           └── terraform.tfvars
│   │
│   ├── frontend/
│   │   └── dev/
│   │
│   └── global/
│       ├── acm-global/
│       └── dns/
│
├── Modules/
│   ├── Network/
│   │   ├── VPC/
│   │   ├── IGW/
│   │   ├── Nat/
│   │   ├── Subnets/
│   │   ├── Route-Tables/
│   │   ├── security-groups/
│   │   └── Endpoints/
│   │
│   ├── Security/
│   │   ├── acm/
│   │   └── github-oidc/
│   │       ├── github-oidc-provider/
│   │       └── github-oidc-role/
│   │
│   ├── Storage/
│   │   ├── s3/
│   │   └── cloudfront/
│   │
│   └── dns/
│
└── README.md
```

## GitHub Actions Workflows

The repository contains four manually triggered infrastructure workflows.

| Workflow | Responsibility |
|---|---|
| `dev-network-vpc.yml` | Deploy or destroy VPC infrastructure |
| `dev-global-acm.yml` | Deploy or destroy ACM certificate |
| `dns-r53.yml` | Manage Route 53 DNS |
| `dev-frontend-infra.yml` | Deploy or destroy S3 and CloudFront infrastructure |

### Pipeline Execution

Each infrastructure workflow follows this process:

1. Checkout the GitHub repository.
2. Authenticate with AWS using GitHub OIDC.
3. Configure Terraform.
4. Initialize Terraform.
5. Check Terraform formatting.
6. Validate Terraform configuration.
7. Generate Terraform execution plan.
8. Apply or destroy infrastructure based on the selected action.

## GitHub OIDC Authentication

This project uses GitHub OIDC federation to authenticate GitHub Actions with AWS IAM.

**Authentication process:**

1. GitHub Actions requests an OIDC token.
2. AWS IAM validates the token and trust policy.
3. AWS issues temporary credentials.
4. Terraform uses the temporary credentials to provision AWS resources.

Separate IAM roles are configured for Terraform, frontend and backend workloads.

## Terraform State Management

Terraform state is maintained remotely using an Amazon S3 backend.

Remote state allows infrastructure configurations to share outputs and reference resources created by other Terraform configurations.

The frontend infrastructure references DNS and ACM outputs through Terraform remote state.

## AWS Infrastructure Configuration

The development environment uses:

- AWS region: `eu-north-1` for frontend infrastructure.
- Environment: `dev`.
- Frontend domain: `dev.navald.online`.
- Root domain: `navald.online`.
- Frontend hosting: Amazon S3 and CloudFront.

The VPC configuration defines a `10.0.0.0/16` CIDR block with public and private subnet ranges across three Availability Zones in `ap-south-1`.

## Setup and Deployment

### Prerequisites

- AWS account
- GitHub account
- Terraform installed
- AWS CLI installed
- Git installed
- Registered domain name
- Appropriate AWS IAM permissions

### GitHub Configuration

Configure the following in the GitHub repository:

**Repository → Settings → Secrets and variables → Actions**

Required configuration:

| Type | Name | Description |
|---|---|---|
| Secret | `AWS_ROLE_ARN` | IAM role ARN used by the infrastructure workflow |
| Variable | `AWS_REGION` | AWS region for the selected workflow |

Configure the GitHub environment named `Development` and add the required environment-level secret and variable.

### Deploy Infrastructure

1. Open the GitHub repository.
2. Navigate to **Actions**.
3. Select the required infrastructure workflow.
4. Click **Run workflow**.
5. Select the `dev` branch.
6. Choose `apply` as the Terraform action.
7. Start the workflow and monitor its execution.

To remove infrastructure, select `destroy` only after verifying the resources and