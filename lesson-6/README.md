# Lesson 6 - Monitoring of 3rd Party Services

## Tasks

1. Set up and configure Blackbox Exporter to monitor the robot_dreams website

### Blackbox Exporter Installation

```bash
# Update the Helm chart repository
helm repo update

# Customize the values.yaml file for Blackbox exporter deployment
helm show values prometheus-community/prometheus-blackbox-exporter  > ./helm/values.yaml

# values.yaml file modifications
#config:
#  modules:
#    http_2xx:
#      prober: http
#      timeout: 5s
#      http:
#        valid_http_versions: ["HTTP/1.1", "HTTP/2.0"]
#        valid_status_codes: []  # defaults to 2xx
#        follow_redirects: true
#
#serviceMonitor:
#  enabled: true
#  targets:
#    - name: robot-dreams
#      url: https://robotdreams.cc
#      labels:
#        release: prometheus
#        env: production

# Deploy Blackbox Exporter using Helm with the customized values.yaml file
helm install blackbox-exporter prometheus-community/prometheus-blackbox-exporter --namespace monitoring
```

### Screenshots

#### ServiceMonitor for robotdreams.cc using Blackbox Exporter in browser
![ServiceMonitor for robotdreams.cc using Blackbox Exporter in browser](./images/image_1.png)
---

#### Example of a metric graph from the Blackbox Exporter in browser
![Example of a metric from the Blackbox Exporter in browser](./images/image_2.png)