provider "kubernetes" {
  config_path = pathexpand(var.kubeconfig_path)
}

resource "kubernetes_namespace" "demo" {
  metadata {
    name = var.namespace
  }
}
