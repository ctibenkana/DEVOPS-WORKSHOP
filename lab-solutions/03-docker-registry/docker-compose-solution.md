# Docker Compose Solution - Module 03

This is the solution for running multiple services together.

## docker-compose.yml

```yaml
# ================================================
# Docker Compose for Simple API Development
# ================================================
version: '3.8'

services:
  # ============================================
  # Simple API Service
  # ============================================
  api:
    build:
      context: ./simple-api
      dockerfile: Dockerfile
    container_name: simple-api
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
      - PORT=3000
      - LOG_LEVEL=info
    healthcheck:
      test: ["CMD", "wget", "--no-verbose", "--tries=1", "--spider", "http://localhost:3000/health"]
      interval: 30s
      timeout: 3s
      retries: 3
      start_period: 5s
    restart: unless-stopped
    networks:
      - workshop-network

  # ============================================
  # Prometheus (for monitoring exercise)
  # ============================================
  prometheus:
    image: prom/prometheus:latest
    container_name: prometheus
    ports:
      - "9090:9090"
    volumes:
      - ./monitoring/prometheus.yml:/etc/prometheus/prometheus.yml:ro
      - prometheus-data:/prometheus
    command:
      - '--config.file=/etc/prometheus/prometheus.yml'
      - '--storage.tsdb.path=/prometheus'
    restart: unless-stopped
    networks:
      - workshop-network

  # ============================================
  # Grafana (for dashboards)
  # ============================================
  grafana:
    image: grafana/grafana:latest
    container_name: grafana
    ports:
      - "3001:3000"
    environment:
      - GF_SECURITY_ADMIN_PASSWORD=workshop
      - GF_USERS_ALLOW_SIGN_UP=false
    volumes:
      - grafana-data:/var/lib/grafana
    restart: unless-stopped
    networks:
      - workshop-network
    depends_on:
      - prometheus

# ============================================
# Networks
# ============================================
networks:
  workshop-network:
    driver: bridge

# ============================================
# Persistent Volumes
# ============================================
volumes:
  prometheus-data:
  grafana-data:
```

## Usage

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Check status
docker-compose ps

# Stop all services
docker-compose down

# Stop and remove volumes (full cleanup)
docker-compose down -v
```

## What Each Service Does

| Service | Port | Purpose |
|---------|------|---------|
| api | 3000 | Your simple-api application |
| prometheus | 9090 | Metrics collection |
| grafana | 3001 | Visualization dashboards |

## Accessing Services

- API: http://localhost:3000
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3001 (admin/workshop)
