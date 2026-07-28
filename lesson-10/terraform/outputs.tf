output "namespace" {
  description = "Kubernetes namespace where the stack is deployed"
  value       = var.namespace
}

output "prometheus_url" {
  description = "Prometheus URL (via port-forward)"
  value       = "http://localhost:9090"
}

output "grafana_url" {
  description = "Grafana URL (via port-forward)"
  value       = "http://localhost:3000"
}
