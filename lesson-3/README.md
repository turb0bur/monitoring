# Lesson 3 - Prometheus on Kubernetes

## Tasks

1. Deploy Prometheus using Helm
2. Connect exporters to the cluster

### Deploying Prometheus using Helm

```bash
# Helm installation
brew install helm

# Add the Prometheus Helm chart repository
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts

# Update the Helm chart repository
helm repo update

# Customize the values.yaml file for Prometheus deployment
helm show values prometheus-community/kube-prometheus-stack > ./helm/values.yaml

# values.yaml file modifications
# Disable Grafana and Alertmanager
# grafana:
#   enabled: false
# alertmanager:
#   enabled: false

# Deploy Prometheus using Helm with the customized values.yaml file
helm install prometheus prometheus-community/kube-prometheus-stack -f ./helm/values.yaml --namespace monitoring --create-namespace

# Verify the deployment
helm ls -n monitoring
kubectl get all -n monitoring
```

### Screenshots

#### Helm chart installation in Terminal
![Prometheus resources in Terminal](./images/image_1.png)

#### Prometheus resources in Docker Desktop 
![Prometheus resources in Docker Desktop](./images/image_2.png)

#### Prometheus targets health in browser 
![Prometheus targets health in browser](./images/image_3.png)

#### Prometheus Kubelet targets health in browser]
![Prometheus Kubelet targets health in browser](./images/image_4.png)
