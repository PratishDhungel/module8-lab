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
  name  = "flask_app_tf"
  image = docker_image.flask.image_id

  ports {
    internal = 5000
    external = 5001
  }
}
