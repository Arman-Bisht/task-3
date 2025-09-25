terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  # This will work from within Docker container
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx_container" {
  image = docker_image.nginx.image_id
  name  = "terraform-nginx"
  
  ports {
    internal = 80
    external = 8080
  }
  
  restart = "unless-stopped"
}

output "container_id" {
  description = "ID of the Docker container"
  value       = docker_container.nginx_container.id
}

output "container_name" {
  description = "Name of the Docker container"
  value       = docker_container.nginx_container.name
}

output "container_ports" {
  description = "Port mapping of the container"
  value       = docker_container.nginx_container.ports
}