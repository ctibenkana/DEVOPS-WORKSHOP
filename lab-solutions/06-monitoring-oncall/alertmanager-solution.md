# Alertmanager Configuration Solution - Module 06

This is the solution for configuring alerts.

## alertmanager.yml

```yaml
# ================================================
# Alertmanager Configuration - DevOps Workshop
# ================================================

global:
  resolve_timeout: 5m

# ============================================
# Route Tree
# ============================================
route:
  # Default receiver
  receiver: 'workshop-team'
  
  # Group alerts by these labels
  group_by: ['alertname', 'severity']
  
  # Wait before sending first notification
  group_wait: 30s
  
  # Wait before sending subsequent notifications
  group_interval: 5m
  
  # How long to wait before resending
  repeat_interval: 4h
  
  # Child routes for specific alerts
  routes:
    # Critical alerts go to Slack immediately
    - match:
        severity: critical
      receiver: 'slack-critical'
      group_wait: 10s
      
    # Warning alerts go to email
    - match:
        severity: warning
      receiver: 'email-team'

# ============================================
# Receivers
# ============================================
receivers:
  # Default: just log (for workshop)
  - name: 'workshop-team'
    webhook_configs:
      - url: 'http://localhost:5001/webhook'
        send_resolved: true

  # Slack for critical alerts
  - name: 'slack-critical'
    slack_configs:
      - api_url: 'https://hooks.slack.com/services/YOUR/WEBHOOK/URL'
        channel: '#alerts'
        title: '🚨 {{ .Status | toUpper }}: {{ .CommonAnnotations.summary }}'
        text: '{{ .CommonAnnotations.description }}'
        send_resolved: true

  # Email for warnings
  - name: 'email-team'
    email_configs:
      - to: 'team@example.com'
        from: 'alertmanager@example.com'
        smarthost: 'smtp.example.com:587'
        auth_username: 'alertmanager@example.com'
        auth_password: 'secret'

# ============================================
# Inhibition Rules
# ============================================
inhibit_rules:
  # If critical is firing, suppress warnings for same alertname
  - source_match:
      severity: 'critical'
    target_match:
      severity: 'warning'
    equal: ['alertname']
```

## Alert Rules (alerts.yml)

```yaml
groups:
  - name: simple-api-alerts
    rules:
      # API is down
      - alert: SimpleAPIDown
        expr: up{job="simple-api"} == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "Simple API is down"
          description: "The simple-api has been unreachable for more than 1 minute."

      # High request rate
      - alert: HighRequestRate
        expr: rate(simple_api_requests_total[5m]) > 100
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High request rate detected"
          description: "Request rate is {{ $value }} req/s"

      # Too many errors
      - alert: HighErrorRate
        expr: rate(simple_api_errors_total[5m]) > 10
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High error rate"
          description: "Error rate is {{ $value }} errors/s"
```

## Testing Alerts

1. Stop the simple-api container
2. Wait 1 minute
3. Check Alertmanager UI: http://localhost:9093
4. See the SimpleAPIDown alert firing
