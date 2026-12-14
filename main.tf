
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

# Download the Nginx Docker image
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

# Create the Nginx Docker container
resource "docker_container" "nginx_container" {
  name  = "task3-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8081
  }
}
