variable "namespace" {
  description = "Kubernetes namespace for Prometheus and Grafana"
  type        = string
  default     = "observability"
}

variable "helm_release_name" {
  description = "Helm release name for kube-prometheus-stack"
  type        = string
  default     = "prometheus"
}

variable "chart_version" {
  description = "Version of kube-prometheus-stack Helm chart"
  type        = string
  default     = null
}

variable "helm_values" {
  description = "Helm chart values as key-value pairs"
  type        = map(string)
  default = {
    "grafana.enabled"      = "true"
    "alertmanager.enabled" = "false"
    "crds.enabled"         = "false"
  }
}
