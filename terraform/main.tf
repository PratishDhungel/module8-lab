terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "flask" {
  name         = "module8-flask:latest"
  keep_locally = true
}

resource "docker_container" "flask" {
  name  = "flask_app"
  image = docker_image.flask.latest

  ports {
    internal = 5000
    external = 5001
  }
}
