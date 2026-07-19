# Lesson 10 - Prometheus Deployment Automation

## Tasks

1. Automate the deployment of Prometheus + Grafana using Terraform
2. Deliverable: Terraform code

### Terraform Files Structure

```
terraform/
├── config.tf             # Terraform configuration and required providers versions
├── providers.tf          # Helm and Kubernetes providers
├── main.tf               # Kubernetes namespace + Helm release
├── variables.tf          # Input variables
├── outputs.tf            # Prometheus and Grafana URLs
└── .terraform.lock.hcl   # Provider version lock file
```

### Deployment

```bash
cd lesson-10/terraform

# Initialize Terraform and download providers
terraform init

# Preview changes
terraform plan

# Apply
terraform apply
```

### Configuration

Helm values are configurable via `helm_values` variable in `variables.tf`:

```hcl
variable "helm_values" {
  default = {
    "grafana.enabled"      = "true"
    "alertmanager.enabled" = "false"
    "crds.enabled"         = "false"  # Skip CRDs to avoid conflicts with existing installations
  }
}
```

### Outputs

```bash
cd lesson-10/terraform && terraform output
```

| Output | Value |
|--------|-------|
| `namespace` | `observability` |
| `prometheus_url` | `http://localhost:9090` |
| `grafana_url` | `http://localhost:3000` |

### Accessing Grafana

```bash
# Get admin password
kubectl get secret --namespace observability prometheus-grafana \
  -o jsonpath="{.data.admin-password}" | base64 --decode

# Port-forward Grafana
kubectl port-forward --namespace observability svc/prometheus-grafana 3000:80 &
```

### Screenshots

#### Terraform outputs and the Prometheus and Grafana deployment in Terminal
![Terraform outputs and the Prometheus and Grafana deployment in Terminal](./images/image_1.png)
