# Lesson 8 - Logging with Grafana Loki

## Tasks

1. Deploy Loki and Promtail
2. Collect logs from the node

### Deploying Loki using Helm

```bash
# Add Helm chart repository for Grafana community charts
helm repo add grafana-community https://grafana-community.github.io/helm-charts

# Update the Helm chart repository
helm repo update

# Copy-paste the  content into from https://grafana.com/docs/loki/latest/setup/install/helm/install-monolithic/ 
# into a file named loki-values.yaml in the helm directory

# Install Loki in loki namespace
helm install loki grafana-community/loki \
  --namespace loki \
  --create-namespace \
  -f ./helm/loki-values.yaml
```

### Deploying Promtail using Helm

```bash
# Add Grafana Helm chart repository 
helm repo add grafana https://grafana.github.io/helm-charts

# Update the Helm chart repository
helm repo update

# Install Promtail in loki namespace
helm install promtail grafana/promtail \
  --namespace loki \
  --set "config.clients[0].url=http://loki-gateway.loki.svc.cluster.local/loki/api/v1/push"
```

### Verifying Logs

```bash
# Port-forward Loki gateway
kubectl port-forward --namespace loki svc/loki-gateway 3100:80 &

# Push a test log
curl -H "Content-Type: application/json" -XPOST -s "http://127.0.0.1:3100/loki/api/v1/push" \
  --data-raw "{\"streams\": [{\"stream\": {\"job\": \"test\"}, \"values\": [[\"$(date +%s)000000000\", \"fizzbuzz\"]]}]}"

# Query logs
curl "http://127.0.0.1:3100/loki/api/v1/query_range" --data-urlencode 'query={job="test"}' | jq .data.result
```

### Screenshots

#### Helm chart installation in Terminal
![Loki resources in Terminal](./images/image_1.png)

#### Grafana Loki logs from desktop-worker node in browser
![Grafana Loki logs from desktop-worker node in browser](./images/image_2.png)

#### Grafana Loki logs from loki/promtail job in browser
![Grafana Loki logs from loki/promtail job in browser](./images/image_3.png)