terraform {
  required_providers {
    gitea = {
      source  = "go-gitea/gitea"
      version = "~> 0.6.0"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}

provider "gitea" {
  base_url = var.gitea_url
  token    = var.gitea_token
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "gitea_repository" "repo" {
  username    = var.gitea_username
  name        = var.gitea_repo_name
  description = "Repository for the Terraform Docker Exam"
  private     = false
}

resource "docker_image" "nginx" {
  name         = "nginx:1.29.4"
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "exam-web-server"

  ports {
    internal = 80
    external = 8080
  }
}