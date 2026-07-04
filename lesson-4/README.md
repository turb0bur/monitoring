# Lesson 4 - Grafana Visualisation

## Tasks

1. Create a custom dashboard with 5 panels
2. Use variables in panels

### Dashboard queries
```promql
# Number of Deployments
count(kube_deployment_status_replicas_available{namespace="$namespace"} > 0)

# Running Pods
count(kube_pod_status_phase{namespace="$namespace", phase="Running"})

# Pod Restarts
sum(increase(kube_pod_container_status_restarts_total{namespace="$namespace"}[1h]))

# Number of Services
count(kube_deployment_status_replicas_available{namespace="$namespace"} > 0)

# Pod status
kube_pod_status_phase{namespace="$namespace", phase="Running"} == 1
sum(rate(kube_pod_container_status_restarts_total{namespace="$namespace"}[5m])) by (pod)

# CPU Usage by Namespace
sum(rate(container_cpu_usage_seconds_total{namespace="$namespace"}[5m])) by (pod)

# Memory Usage by Namespace
sum(container_memory_usage_bytes{namespace="$namespace"}) by (pod) / 1024 / 1024
```

### Screenshots

#### Prometheus chart resources in Terminal
![Prometheus resources in Terminal](images/image_1.png)

#### Prometheus resources in Docker Desktop 
![Prometheus resources in Docker Desktop](images/image_2.png)

#### Custom Grafana Dashboard
![Custom Grafana Dashboard](images/image_3.png)