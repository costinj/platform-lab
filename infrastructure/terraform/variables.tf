variable "kubeconfig_path" {
  description = "Path to the kubeconfig file used by the Kubernetes provider"
  type        = string
  default     = "~/.kube/config"
}

variable "namespace" {
  description = "Namespace used for the local demo deployment"
  type        = string
  default     = "platform-lab"
}
