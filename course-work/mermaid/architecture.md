```mermaid
%%{init: {
  "theme": "base",
  "themeVariables": {
    "primaryColor": "#e8f4fd",
    "primaryTextColor": "#1a3a5c",
    "primaryBorderColor": "#4a90d9",
    "lineColor": "#6b7280",
    "secondaryColor": "#f0fdf4",
    "tertiaryColor": "#fdf4ff"
  }
}}%%

flowchart TB
    subgraph K8S["☸️  Kubernetes Cluster  (1 master · 2 workers)"]
        direction TB

        subgraph NODES["Infrastructure"]
            direction LR
            subgraph WORKERS["Worker nodes"]
                direction LR
                W1["🖥️ Worker node 1\n─────────────\nfrontend pod\nbackend API pod\nnode-exporter"]
                W2["🖥️ Worker node 2\n─────────────\ndb pod\nbackend API pod\nnode-exporter"]
            end
            MASTER["🖥️ Master node\n─────────────\nkube-apiserver\nkube-scheduler\ncontroller-manager"]
            KSM["📊 kube-state-metrics\nCluster object state"]
        end

        subgraph COLLECT["Collection layer"]
            direction LR
            ALLOY["🔄 Grafana Alloy\nLogs · Traces\nOTLP receiver"]
            PROM["🔥 Prometheus\nScrapes /metrics\nServiceMonitor CRDs"]
        end

        subgraph STORE["Storage layer"]
            direction LR
            TEMPO["🔍 Tempo\nTraces\nTraceQL"]
            LOKI["🗃️ Loki\nLogs\nLogQL"]
            TSDB["🗄️ Prometheus TSDB\nMetrics\nPromQL"]
        end

        subgraph VIZ["Visualization & alerting"]
            direction LR
            GRAFANA["📈 Grafana\nDashboards · Alerts\nLogs · Traces"]
            AM["🚨 Alertmanager\nRouting · Silencing\nSlack · Email"]
        end
    end

    %% Infrastructure → Collection
    W1      -->|"app logs & traces\n(OTLP)"| ALLOY
    W2      -->|"app logs & traces\n(OTLP)"| ALLOY
    W1      -->|"node + container\nmetrics"| PROM
    W2      -->|"node + container\nmetrics"| PROM
    MASTER  -->|"API server metrics"| PROM
    KSM     -->|"k8s object metrics"| PROM

    %% Collection → Storage
    ALLOY   -->|"traces"| TEMPO
    ALLOY   -->|"logs"| LOKI
    PROM    -->|"metrics"| TSDB

    %% Storage → Visualization
    TEMPO   --> GRAFANA
    LOKI    --> GRAFANA
    TSDB    --> GRAFANA
    TSDB    -->|"alert rules"| AM

    %% Styles
    classDef node     fill:#dbeafe,stroke:#3b82f6,color:#1e3a5f,rx:8
    classDef collect  fill:#fce7f3,stroke:#db2777,color:#831843,rx:8
    classDef storage  fill:#fef3c7,stroke:#d97706,color:#78350f,rx:8
    classDef viz      fill:#d1fae5,stroke:#059669,color:#064e3b,rx:8

    class MASTER,W1,W2,KSM node
    class PROM,ALLOY collect
    class TSDB,LOKI,TEMPO storage
    class GRAFANA,AM viz
```
