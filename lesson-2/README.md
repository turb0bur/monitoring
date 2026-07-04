# Lesson 2 - PromQL

## Tasks

1. Create 5 PromQL queries
2. Add a new exporter — cAdvisor

## Deliverables

- 5 PromQL queries using:
  - Aggregation
  - Aggregation over time
  - `histogram_quantile`
- Provide the cAdvisor config

### PromQL Queries

```promql
# 1. Aggregation: Average CPU usage across all instances
avg(rate(container_cpu_usage_seconds_total[5m]))

# 2. Aggregation over time: Average memory usage over the last hour
avg_over_time(container_memory_usage_bytes[1h])

# 3. histogram_quantile: 95th percentile of heap allocations by size over the last 15 minutes
histogram_quantile(0.95, sum(rate(go_gc_heap_allocs_by_size_bytes_bucket[15m])) by(le))

# 4. Aggregation: Total number of HTTP requests across all instances
sum(rate(http_requests_total[5m]))

# 5. Aggregation over time: Maximum disk I/O over the last 30 minutes
max_over_time(container_fs_io_time_seconds_total[30m])

```

### cAdvisor scraper configuration

```yaml
scrape_configs:
  - job_name: 'cAdvisor'
    static_configs:
      - targets: ['localhost:8080']
```

