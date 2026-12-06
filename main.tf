resource "docker_network" "app_network" {
  name = var.network_name
}

resource "docker_image" "flask" {
  name = "custom-flask:latest"

  build {
    context    = "${path.module}/flask-app"
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "flask" {
  name  = "flask-app"
  image = docker_image.flask.image_id

  networks_advanced {
    name = docker_network.app_network.name
  }

  volumes {
    host_path      = abspath("${path.module}/flask-app/logs")
    container_path = "/app/logs"
  }
}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "nginx" {
  name  = "nginx-proxy"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }

  networks_advanced {
    name = docker_network.app_network.name
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/nginx.conf")
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }

  depends_on = [
    docker_container.flask
  ]
}
