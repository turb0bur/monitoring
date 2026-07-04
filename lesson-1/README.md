# Lesson 1 - Intro

## Tasks

1. Install Prometheus and Node Exporter on the host OS
2. Collect system metrics
3. Analyze the `prometheus.yml` configuration file

## Deliverables

- Save the set of commands used to install Prometheus and Node Exporter
- Provide a list of metrics that show CPU usage on your OS
- Provide the `prometheus.yml` file
- What is the configured metrics scrape interval?
- How many metrics sources (targets) are configured?


### Commands to install Prometheus and Node Exporter

```bash
# Install and start Prometheus using Homebrew
brew install prometheus
brew services start prometheus

# Install and start Node Exporter using Homebrew
brew install node_exporter
brew services start node_exporter

# Edit the configuration file to add the node_exporter target
vi /opt/homebrew/etc/prometheus.yml 

# Restart Prometheus to apply the new configuration
brew services restart prometheus

# Stop and disable services after homework is completed
brew services stop prometheus
brew services stop node_exporter
```

### System (CPU) Metrics

| Metric | Description |
|--------|-------------|
| `node_cpu_seconds_total{mode="user"}` | Time spent in user space |
| `node_cpu_seconds_total{mode="system"}` | Time spent in kernel space |
| `node_cpu_seconds_total{mode="idle"}` | Time CPU was idle |
| `node_cpu_seconds_total{mode="nice"}` | Time spent on low-priority user processes |

### prometheus.yml Analysis

```yaml
global:
  scrape_interval: 60s # Custom scrape interval for all targets

scrape_configs: # List of scrape configurations: 2 targets (Prometheus and Node Exporter)
  - job_name: "prometheus" # Prometheus scrapes itself (self-monitoring)
    static_configs:
    - targets: ["localhost:9090"] 
  - job_name: "node" # Node Exporter exposes host OS metrics
    static_configs:
    - targets: ["localhost:9100"]
```


