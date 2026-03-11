resource "kubernetes_deployment" "fast_app" {
  metadata {
    name = "fast-app"
    namespace = kubernetes_namespace.demo.metadata[0].name
    labels = {
      app = "fast-app"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "fast-app"
      }
    }

    template {
      metadata {
        labels = {
          app = "fast-app"
        }
      }

      spec {
        container {
          name  = "fast-app"
          image = "localhost/fast-app:dev"
          image_pull_policy = "Never"

          port {
            container_port = 8000
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "fast_app" {
  metadata {
    name = "fast-app"
    namespace = kubernetes_namespace.demo.metadata[0].name
  }

  spec {
    selector = {
      app = "fast-app"
    }

    port {
      port        = 80
      target_port = 8000
    }
  }
}
