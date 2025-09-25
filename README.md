# Infrastructure as Code (IaC) with Terraform and Docker

This project demonstrates Infrastructure as Code (IaC) principles using Terraform to provision and manage Docker containers locally. The setup uses Terraform running in a Docker container to manage Docker infrastructure, eliminating the need for local Terraform installation.

## 🎯 Objective

Provision a local Docker container using Terraform, demonstrating the complete IaC lifecycle including planning, applying, state management, and destruction.

## 🛠️ Tools Used

- **Terraform**: Infrastructure as Code tool for provisioning and managing infrastructure
- **Docker**: Containerization platform for running applications
- **Nginx**: Web server used as the containerized application

## 📁 Project Structure

```
.
├── main.tf                    # Terraform configuration file
├── .terraform.lock.hcl        # Terraform provider lock file
├── terraform.tfstate          # Terraform state file (created after apply)
├── terraform.tfstate.backup   # Terraform state backup
├── .terraform/                # Terraform working directory
└── README.md                  # This file
```

## 🚀 Quick Start

### Prerequisites

- Docker installed and running on your system
- Basic understanding of Terraform and Docker concepts

### Running Terraform in Docker

This project uses Terraform running in a Docker container, so no local Terraform installation is required.

## 📋 Step-by-Step Instructions

### 1. Initialize Terraform

```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest init
```

### 2. Plan Infrastructure Changes

```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest plan
```

### 3. Apply Configuration

```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest apply -auto-approve
```

### 4. Verify Deployment

Check if the container is running:
```bash
docker ps
```

Test the nginx server:
```bash
curl http://localhost:8080
```

### 5. Check Terraform State

List managed resources:
```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest state list
```

Show detailed resource information:
```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest state show docker_container.nginx_container
```

### 6. Destroy Infrastructure

```bash
docker run --rm -v ${PWD}:/workspace -v /var/run/docker.sock:/var/run/docker.sock -w /workspace hashicorp/terraform:latest destroy -auto-approve
```

## 🏗️ Infrastructure Components

### Docker Provider Configuration

```hcl
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
```

### Resources Created

1. **Docker Image**: `nginx:latest`
   - Pulls the official nginx image from Docker Hub
   - Configured not to keep locally after destruction

2. **Docker Container**: `terraform-nginx`
   - Runs nginx web server
   - Port mapping: `8080:80` (host:container)
   - Restart policy: `unless-stopped`

### Outputs

The configuration provides the following outputs:
- `container_id`: Unique identifier of the created container
- `container_name`: Name of the container (`terraform-nginx`)
- `container_ports`: Port mapping configuration

## 🔧 Configuration Details

### main.tf Breakdown

```hcl
# Docker image resource
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

# Docker container resource
resource "docker_container" "nginx_container" {
  image = docker_image.nginx.image_id
  name  = "terraform-nginx"
  
  ports {
    internal = 80
    external = 8080
  }
  
  restart = "unless-stopped"
}
```

## 🎯 Learning Outcomes

This project demonstrates:

- **Infrastructure as Code**: Managing infrastructure through declarative configuration files
- **Terraform Workflow**: Complete lifecycle from init to destroy
- **State Management**: Understanding Terraform state and its importance
- **Docker Integration**: Using Terraform with Docker provider
- **Containerized Tools**: Running Terraform in Docker for consistency

## 🐛 Troubleshooting

### Common Issues

1. **Docker not running**: Ensure Docker Desktop is running
2. **Permission issues**: Make sure Docker socket is accessible
3. **Port conflicts**: Ensure port 8080 is not in use by other applications

### Useful Commands

```bash
# Check Docker status
docker --version

# List all containers (including stopped)
docker ps -a

# View container logs
docker logs terraform-nginx

# Remove all stopped containers
docker container prune
```

## 🔄 Terraform Commands Reference

| Command | Description |
|---------|-------------|
| `terraform init` | Initialize working directory |
| `terraform plan` | Show execution plan |
| `terraform apply` | Apply configuration |
| `terraform destroy` | Destroy infrastructure |
| `terraform state list` | List resources in state |
| `terraform state show <resource>` | Show resource details |

## 📚 Additional Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Docker Provider Documentation](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs)
- [Docker Documentation](https://docs.docker.com/)

## 📄 License

This project is for educational purposes and is available under the MIT License.

---

**Note**: This project uses Terraform in Docker to avoid local installation requirements and ensure consistent execution across different environments.