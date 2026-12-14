# Task 3 – Infrastructure as Code (IaC) with Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using **Terraform** to provision and manage a Docker container on an Ubuntu EC2 instance.

I used the Terraform Docker provider to download the Nginx image, create a Docker container, verify the application, inspect Terraform state, and destroy the infrastructure.

**Internship:** Elevate Labs – DevOps Internship  
**Task:** Task 3 – Infrastructure as Code (IaC) with Terraform

---

## Objectives

- Understand Infrastructure as Code (IaC).
- Install and configure Terraform on Ubuntu.
- Configure the Terraform Docker provider.
- Provision an Nginx Docker container using Terraform.
- Execute Terraform workflow commands.
- Verify Docker images and containers.
- Inspect Terraform state.
- Destroy infrastructure using Terraform.

---

## Tools and Technologies

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud virtual machine |
| Ubuntu | Operating system |
| Docker | Container platform |
| Terraform | Infrastructure automation |
| Nginx | Web server |
| Git | Version control |
| GitHub | Project repository |

---

## Project Architecture

```text
             AWS EC2 Instance
                    |
                  Ubuntu
                    |
             Docker Engine
                    |
                Terraform
                    |
             Docker Provider
                    |
             Nginx Docker Image
                    |
             Nginx Container
                    |
              Port Mapping
              Host: 8081
              Container: 80
                    |
              Nginx Web Page
```

---

## Project Structure

```text
terraform-docker-task3/
│
├── main.tf
├── README.md
├── .gitignore
├── .terraform.lock.hcl
│
├── screenshots/
│   ├── 01-docker-version-and-helloworld.png
│   ├── 02-terraform-init.png
│   ├── 03-terraform-validate-and-plan.png
│   ├── 04-terraform-apply.png
│   ├── 05-docker-container.png
│   ├── 06-terraform-state-list.png
│   ├── 07-nginx-browser.png
│   └── 08-terraform-destroy.png
│
└── execution-logs/
```

---

## Terraform Configuration – main.tf

The `main.tf` file defines the Docker provider, Nginx image, and Docker container.

```hcl
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx_container" {
  name  = "task3-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8081
  }
}
```

### Configuration Explanation

- `required_providers`: Specifies the Docker provider.
- `provider "docker"`: Connects Terraform to the local Docker daemon.
- `docker_image`: Downloads the Nginx image.
- `docker_container`: Creates the Nginx container.
- `internal = 80`: Nginx container port.
- `external = 8081`: Host port used to access Nginx.
- `keep_locally = true`: Keeps the image locally when Terraform destroys the image resource.

---

## Implementation – Step by Step

### Step 1: Install Docker

Installed Docker on the Ubuntu EC2 instance.

```bash
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
```

Verify Docker:

```bash
docker --version
docker images
```

### Step 2: Install Terraform

Installed Terraform and verified the installation.

```bash
terraform --version
```

### Step 3: Create Project Directory

```bash
mkdir terraform-docker-task3
cd terraform-docker-task3
```

Created the Terraform configuration file:

```bash
nano main.tf
```

Added the Docker provider and resource configuration.

### Step 4: Initialize Terraform

```bash
terraform init
```

Initialized the working directory and downloaded the required Docker provider.

### Step 5: Format and Validate

```bash
terraform fmt
terraform validate
```

Formatted and validated the Terraform configuration.

### Step 6: Review Execution Plan

```bash
terraform plan
```

Reviewed the resources Terraform planned to create.

### Step 7: Apply Terraform Configuration

```bash
terraform apply
```

Confirmed the operation and successfully created the Nginx Docker image and container.

### Step 8: Verify Docker Resources

```bash
docker images
docker ps
```

Verified the Nginx image and running container.

### Step 9: Verify Nginx Application

```bash
curl http://localhost:8081
```

Accessed the Nginx application through a browser:

```text
http://EC2-PUBLIC-IP:8081
```

The Nginx welcome page was displayed successfully.

### Step 10: Verify Terraform State

```bash
terraform state list
```

The state contained these resources before destroy:

```text
docker_image.nginx
docker_container.nginx_container
```

### Step 11: Destroy Infrastructure

```bash
terraform destroy
```

Confirmed the operation and successfully destroyed the Terraform-managed container and removed its resources from Terraform state.

---

## Project Screenshots

### 1. Docker Installation and Run Hello World

![Docker Version and Hello World](screenshots/01-docker-version-and-helloworld.png)

### 2. Terraform Initialization

![Terraform Init](screenshots/02-terraform-init.png)

### 3. Terraform Validate and Plan

![Terraform Validate and Plan](screenshots/03-terraform-validate-and-plan.png)

### 4. Terraform Apply

![Terraform Apply](screenshots/04-terraform-apply.png)

### 5. Docker Container Verification

![Docker Container](screenshots/05-docker-container.png)

### 6. Terraform State List

![Terraform State List](screenshots/06-terraform-state-list.png)

### 7. Nginx Browser Output

![Nginx Browser](screenshots/07-nginx-browser.png)

### 8. Terraform Destroy

![Terraform Destroy](screenshots/08-terraform-destroy.png)

---

## Execution Logs

The `execution-logs/` directory contains the Terraform command execution logs.

The main commands documented in this project are:

- `terraform init`
- `terraform validate`
- `terraform plan`
- `terraform apply`
- `terraform state list`
- `terraform destroy`

---

## Key Learnings

Through this project, I gained practical experience in:

1. Understanding Infrastructure as Code.
2. Installing and configuring Terraform.
3. Working with Terraform providers and resources.
4. Automating Docker container creation.
5. Understanding Terraform workflow and state management.
6. Verifying Docker images and running containers.
7. Deploying and accessing an Nginx web server.
8. Managing the infrastructure lifecycle using Terraform.

---

## Conclusion

Successfully completed Task 3 by using Terraform to provision and manage an Nginx Docker container on an Ubuntu EC2 instance.

This project helped me understand how Infrastructure as Code simplifies infrastructure provisioning, automation, resource management, and infrastructure lifecycle operations.

---

## GitHub Repository

**Repository:** [terraform-docker-task3](https://github.com/rahulguthi033-tech/terraform-docker-task3)

**GitHub Profile:** [rahulguthi033-tech](https://github.com/rahulguthi033-tech)

**Task:** Elevate Labs – DevOps Internship Task 3

