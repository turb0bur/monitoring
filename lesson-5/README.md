# Lesson 5 - Alertmanager

## Tasks

1. Create an alert where CPU > 80% for two minutes
2. Implement one alert for each method:
   - **USE** (e.g. disk saturation)
   - **RED** (e.g. number of 500 errors)

### Alertmanager installation

```bash
# Customize the values.yaml file to enable Alertmanager
helm show values prometheus-community/kube-prometheus-stack > ./helm/values.yaml

# values.yaml file modifications
# alertmanager:
#   enabled: true

# Deploy Alertmanager resources using Helm with the customized values.yaml file
helm upgrade prometheus prometheus-community/kube-prometheus-stack -f ./helm/values.yaml --namespace monitoring 

# Verify the deployment
helm ls -n monitoring
kubectl get all -n monitoring
```

### Creating alerts

```yaml
# Update the values.yaml file to include the following alert rules under the `additionalPrometheusRulesMap` section
additionalPrometheusRulesMap:
  custom-alerts:
    groups:
    - name: lesson-5
      rules:
      # CPU > 80% for 2 minutes
      - alert: HighCPUUsage
        expr: |
          100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[2m])) * 100) > 80
        for: 2m
        labels:
          severity: warning
          method: USE
        annotations:
          summary: "High CPU usage on {{ $labels.instance }}"
          description: "CPU usage is above 80% for more than 2 minutes"

      # USE - Disk Saturation
      - alert: DiskSaturation
        expr: |
          rate(node_disk_io_time_seconds_total[5m]) > 0.8
        for: 2m
        labels:
          severity: warning
          method: USE
        annotations:
          summary: "Disk saturation on {{ $labels.instance }}"
          description: "Disk is saturated above 80% for more than 2 minutes"

      # RED - HTTP 500 Errors
      - alert: HighErrorRate
        expr: |
          sum(rate(http_requests_total{status=~"5.."}[5m])) > 0
        for: 2m
        labels:
          severity: critical
          method: RED
        annotations:
          summary: "High HTTP 500 error rate"
          description: "There are 500 errors occurring for more than 2 minutes"
```

### Screenshots

#### lesson-5 custom-alert group in Grafana
![lesson-5 custom-alert group in Grafana](./images/image_1.png)
---

#### HighCPUUsage alert in Grafana
![HighCPUUsage alert in Grafana](./images/image_2.png)
---

#### DiskSaturation alert in Grafana
![DiskSaturation alert in Grafana](./images/image_3.png)
---

#### HighErrorRate alert in Grafana
![HighErrorRate alert in Grafana](./images/image_4.png)