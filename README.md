# Task 3 – Infrastructure as Code (IaC) with Terraform

## Elevate Labs DevOps Internship

### Project Objective
Provision a local Docker container using Terraform.

### Tools Used
- Terraform
- Docker
- Nginx
- Ubuntu Linux
- Git and GitHub

### Project Architecture

Terraform → Docker Provider → Docker Image → Docker Container

### Implementation Steps

1. Installed Docker on Ubuntu EC2.
2. Installed Terraform using the official HashiCorp repository.
3. Configured the Docker provider in `main.tf`.
4. Created an Nginx Docker image resource.
5. Created an Nginx Docker container using Terraform.
6. Initialized Terraform using `terraform init`.
7. Validated the configuration using `terraform validate`.
8. Reviewed infrastructure changes using `terraform plan`.
9. Provisioned infrastructure using `terraform apply`.
10. Verified the container using `docker ps`.
11. Tested Nginx using `curl http://localhost:8081`.
12. Inspected resources using `terraform state list`.
13. Destroyed infrastructure using `terraform destroy`.

### Terraform Commands

| Command | Purpose |
|---|---|
| `terraform init` | Initialize Terraform |
| `terraform fmt` | Format configuration |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure |
| `terraform apply` | Create infrastructure |
| `terraform state list` | View managed resources |
| `terraform show` | Display state information |
| `terraform destroy` | Delete infrastructure |

### Application Verification

The Nginx container was successfully created and verified using Docker commands and a local HTTP request.

### Screenshots

See the `screenshots/` directory for project execution evidence.

### Execution Logs

See the `execution-logs/` directory for command execution records.

### Learning Outcomes

- Understanding Infrastructure as Code.
- Understanding Terraform providers and resources.
- Managing Docker containers using Terraform.
- Understanding Terraform state management.
- Provisioning and destroying infrastructure automatically.

**Internship:** Elevate Labs  
**Task:** Task 3 – Infrastructure as Code with Terraform
