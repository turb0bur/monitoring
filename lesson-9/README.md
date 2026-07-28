# Lesson 9 - Tracing with Grafana Tempo

## Tasks

1. Deploy Tempo
2. Deploy Alloy
3. Send a trace to Tempo

### Deploying Tempo using Helm

```bash
# Add Helm chart repositories (if not already added)
helm repo add grafana-community https://grafana-community.github.io/helm-charts
helm repo update

# Pull default values
helm show values grafana-community/tempo > ./helm/tempo-values.yaml

# Install Tempo in tempo namespace
helm install tempo grafana-community/tempo \
  --namespace tempo \
  --create-namespace \
  -f ./helm/tempo-values.yaml
```

### Deploying Alloy using Helm

`alloy-values.yaml`:

```yaml
extraPorts:
  - name: otlp-grpc
    port: 4317
    targetPort: 4317
    protocol: TCP
  - name: otlp-http
    port: 4318
    targetPort: 4318
    protocol: TCP

service:
  internalTrafficPolicy: Local

alloy:
  configMap:
    content: |
      otelcol.receiver.otlp "default" {
        grpc {
          endpoint = "0.0.0.0:4317"
        }
        http {
          endpoint = "0.0.0.0:4318"
        }
        output {
          traces = [otelcol.exporter.otlp.tempo.input]
        }
      }

      otelcol.exporter.otlp "tempo" {
        client {
          endpoint = "tempo.tempo.svc.cluster.local:4317"
          tls {
            insecure = true
          }
        }
      }
```

```bash
# Install Alloy in alloy namespace
helm install alloy grafana/alloy \
  --namespace alloy \
  --create-namespace \
  -f ./helm/alloy-values.yaml
```

### Deploying Test Services

Test services from [go-service-tracing](./go-service-tracing) submodule send traces to `alloy.alloy.svc.cluster.local:4317`.

```bash
# Add the submodule
git submodule add https://github.com/OlegZarevych/go-service-tracing lesson-9/go-service-tracing

# Initialize the submodule after cloning the repo
git submodule update --init --recursive
```

```bash
# Create namespace for test services
kubectl create namespace tempo-test

# Deploy service-a and service-b
kubectl apply -f ./go-service-tracing/k8s/service-a.yaml -n tempo-test
kubectl apply -f ./go-service-tracing/k8s/service-b.yaml -n tempo-test
```

### Verifying Traces

```bash
# Port-forward service-a
kubectl port-forward -n tempo-test svc/service-a 8080:8080 &

# Generate a trace
curl http://localhost:8080/
# Service A received:
```

### Screenshots

#### Tempo, Alloy, and Test Services resources in Terminal
![Tempo, Alloy, and Test Services resources in Terminal](./images/image_1.png)

#### Grafana Tempo traces from service-a in browser
![Grafana Tempo traces from service-a in browser](./images/image_2.png)

#### Grafana Tempo span example from service-a in browser
![Grafana Tempo span example from service-a in browser](./images/image_3.png)