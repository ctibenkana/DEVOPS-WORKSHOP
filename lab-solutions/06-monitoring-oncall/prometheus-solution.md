# Prometheus Configuration Solution - Module 06

This is the solution for configuring Prometheus to monitor the simple-api.

## prometheus.yml

```yaml
# ================================================
# Prometheus Configuration - DevOps Workshop
# ================================================

global:
  scrape_interval: 15s          # How often to scrape targets
  evaluation_interval: 15s       # How often to evaluate rules
  external_labels:
    monitor: 'devops-workshop'

# ============================================
# Alerting Configuration
# ============================================
alerting:
  alertmanagers:
    - static_configs:
        - targets:
            - alertmanager:9093

# ============================================
# Rule Files
# ============================================
rule_files:
  - /etc/prometheus/alerts/*.yml

# ============================================
# Scrape Configurations
# ============================================
scrape_configs:
  
  # Prometheus self-monitoring
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']

  # Simple API metrics
  - job_name: 'simple-api'
    static_configs:
      - targets: ['api:3000']
    metrics_path: /metrics
    scrape_interval: 10s
    
  # Docker daemon metrics (if enabled)
  - job_name: 'docker'
    static_configs:
      - targets: ['host.docker.internal:9323']

  # Node exporter (system metrics)
  - job_name: 'node'
    static_configs:
      - targets: ['node-exporter:9100']
```

## Verification

1. Start Prometheus with this config
2. Go to http://localhost:9090
3. Check Status > Targets - should show all targets "UP"
4. Query: `simple_api_requests_total`

## Key Concepts

| Setting | Purpose |
|---------|---------|
| `scrape_interval` | How often to collect metrics |
| `metrics_path` | Endpoint to scrape (default: /metrics) |
| `static_configs` | List of targets to scrape |
| `job_name` | Label for grouping metrics |
