# Prometheus & Grafana Course Work

## Variant 1 - Kubernetes Cluster Monitoring

### Overview

A Kubernetes cluster running e-commerce microservices (frontend, backend API, database) requires full-stack observability - covering infrastructure health, application performance, logs, and distributed traces.

### Architecture

The monitoring stack is built around 4 layers:

| Layer | Components |
|---|---|
| **Infrastructure** | Master node (kube-apiserver, scheduler, controller-manager), 2 worker nodes (pods + node-exporter), kube-state-metrics |
| **Collection** | Grafana Alloy (logs & traces via OTLP), Prometheus (metrics via ServiceMonitor CRDs) |
| **Storage** | Prometheus TSDB (metrics / PromQL), Loki (logs / LogQL), Tempo (traces / TraceQL) |
| **Visualization & Alerting** | Grafana (dashboards, log explorer, trace viewer), Alertmanager (routing, silencing) |

### Architecture diagram

The Mermaid source is available in [mermaid/architecture.md](./mermaid/architecture.md).

### Stack

| Tool | Role | Namespace |
|---|---|---|
| kube-prometheus-stack | Prometheus + Grafana + Alertmanager | `monitoring` |
| kube-state-metrics | Kubernetes object state metrics | `monitoring` |
| Loki | Log aggregation | `loki` |
| Tempo | Distributed tracing backend | `tempo` |
| Grafana Alloy | OTel Collector — OTLP traces & pod logs | `alloy` |

### Key design decisions

- **Grafana Alloy** is used as the unified OTel collector for both logs and traces instead of separate Promtail + OTel Collector agents, reducing operational overhead.
- **Separate namespaces** per signal type (`monitoring`, `loki`, `tempo`, `alloy`) keep concerns isolated and make RBAC and resource quotas easier to manage.
- **Prometheus scrapes via ServiceMonitor CRDs** rather than static scrape configs, enabling automatic target discovery for new services without redeploying Prometheus.
- **Alertmanager** receives firing alerts from Prometheus recording rules and routes them to Slack/email — decoupled from Grafana alerting to keep the pipeline independent of the UI.
