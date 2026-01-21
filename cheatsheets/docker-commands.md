# Docker Commands Cheatsheet

## Essential Docker Commands for Daily Work

### Docker Installation & Info
```bash
# Check Docker version
docker --version
docker version                    # Detailed version info

# Check Docker info
docker info

# Test Docker installation
docker run hello-world
```

### Image Management
```bash
# List images
docker images
docker image ls

# Search for images
docker search <image-name>

# Pull an image
docker pull <image-name>
docker pull <image-name>:<tag>

# Build an image
docker build -t <image-name>:<tag> .
docker build -t <image-name>:<tag> -f <Dockerfile> <context>

# Tag an image
docker tag <image-id> <new-name>:<tag>
docker tag <old-name>:<tag> <new-name>:<tag>

# Push an image
docker push <image-name>:<tag>

# Remove images
docker rmi <image-id>             # Remove single image
docker rmi $(docker images -q)    # Remove all images
docker image prune                # Remove unused images
docker image prune -a             # Remove all unused images

# Save/Load images
docker save <image-name> > image.tar
docker load < image.tar

# Export/Import images
docker export <container-id> > container.tar
docker import container.tar <image-name>:<tag>

# Inspect image
docker inspect <image-id>
docker history <image-id>         # Show image layers
```

### Container Management
```bash
# List containers
docker ps                         # Running containers
docker ps -a                      # All containers
docker ps -l                      # Latest container

# Run a container
docker run <image-name>
docker run -d <image-name>        # Detached mode
docker run -it <image-name> bash  # Interactive with bash
docker run --name <name> <image>  # Named container
docker run -p 8080:80 <image>     # Port mapping
docker run -v /host:/container <image>  # Volume mount
docker run -e VAR=value <image>   # Environment variable
docker run --rm <image>           # Remove after exit
docker run --restart always <image>  # Auto-restart

# Start/Stop containers
docker start <container-id>
docker stop <container-id>
docker restart <container-id>
docker pause <container-id>
docker unpause <container-id>

# Remove containers
docker rm <container-id>          # Remove stopped container
docker rm -f <container-id>       # Force remove running container
docker rm $(docker ps -aq)        # Remove all stopped containers
docker container prune            # Remove all stopped containers

# Execute commands in container
docker exec <container-id> <command>
docker exec -it <container-id> bash
docker exec -u root <container-id> bash  # As root user

# View container logs
docker logs <container-id>
docker logs -f <container-id>     # Follow logs
docker logs --tail 100 <container-id>  # Last 100 lines
docker logs --since 1h <container-id>  # Last hour

# Inspect container
docker inspect <container-id>
docker top <container-id>         # Running processes
docker stats                      # Resource usage
docker stats <container-id>       # Specific container stats

# Copy files to/from container
docker cp <container-id>:/path/to/file /host/path
docker cp /host/path <container-id>:/path/to/destination

# Attach to container
docker attach <container-id>

# Show port mappings
docker port <container-id>

# Show container changes
docker diff <container-id>
```

### Docker Compose
```bash
# Start services
docker-compose up
docker-compose up -d              # Detached mode
docker-compose up --build         # Build before starting

# Stop services
docker-compose down
docker-compose down -v            # Remove volumes too

# View running services
docker-compose ps

# View logs
docker-compose logs
docker-compose logs -f            # Follow logs
docker-compose logs <service>     # Specific service

# Execute command in service
docker-compose exec <service> <command>
docker-compose exec <service> bash

# Build services
docker-compose build
docker-compose build --no-cache

# Restart services
docker-compose restart
docker-compose restart <service>

# Stop services
docker-compose stop
docker-compose stop <service>

# Start services
docker-compose start
docker-compose start <service>

# Scale services
docker-compose up -d --scale <service>=3

# Validate compose file
docker-compose config

# Pull images
docker-compose pull
```

### Volume Management
```bash
# List volumes
docker volume ls

# Create volume
docker volume create <volume-name>

# Inspect volume
docker volume inspect <volume-name>

# Remove volume
docker volume rm <volume-name>

# Remove unused volumes
docker volume prune

# Remove all volumes
docker volume rm $(docker volume ls -q)
```

### Network Management
```bash
# List networks
docker network ls

# Create network
docker network create <network-name>
docker network create --driver bridge <name>

# Inspect network
docker network inspect <network-name>

# Connect container to network
docker network connect <network> <container>

# Disconnect container from network
docker network disconnect <network> <container>

# Remove network
docker network rm <network-name>

# Remove unused networks
docker network prune
```

### Docker System
```bash
# Show disk usage
docker system df

# Clean up everything
docker system prune               # Remove unused data
docker system prune -a            # Remove all unused data
docker system prune --volumes     # Include volumes

# Show system events
docker events

# Show system-wide information
docker system info
```

### Registry Operations
```bash
# Login to registry
docker login
docker login <registry-url>
docker login -u <username> -p <password> <registry>

# Logout from registry
docker logout
docker logout <registry-url>

# Push image to registry
docker push <registry>/<image>:<tag>

# Pull image from registry
docker pull <registry>/<image>:<tag>

# Tag for registry
docker tag <image>:<tag> <registry>/<image>:<tag>
```

## Dockerfile Best Practices

### Basic Dockerfile Structure
```dockerfile
# Use specific base image version
FROM node:18-alpine

# Add metadata
LABEL maintainer="team@example.com"
LABEL version="1.0"

# Set working directory
WORKDIR /app

# Copy dependency files first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Create non-root user
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

# Change to non-root user
USER nodejs

# Health check
HEALTHCHECK --interval=30s --timeout=3s \
    CMD node healthcheck.js || exit 1

# Start application
CMD ["node", "server.js"]
```

### Multi-stage Build
```dockerfile
# Build stage
FROM node:18 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Production stage
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "dist/server.js"]
```

## Common Docker Patterns

### Run container with all bells and whistles
```bash
docker run -d \
  --name my-app \
  --restart unless-stopped \
  -p 8080:80 \
  -e NODE_ENV=production \
  -e API_KEY=secret \
  -v /host/data:/app/data \
  -v /host/logs:/app/logs \
  --network my-network \
  --memory="512m" \
  --cpus="1.0" \
  --health-cmd="curl -f http://localhost/health || exit 1" \
  --health-interval=30s \
  my-image:latest
```

### Debug a running container
```bash
# Get a shell
docker exec -it <container-id> sh

# Check logs
docker logs --tail 50 -f <container-id>

# Check resource usage
docker stats <container-id>

# Inspect configuration
docker inspect <container-id>

# Check running processes
docker top <container-id>
```

### Clean up everything
```bash
# Stop all containers
docker stop $(docker ps -aq)

# Remove all containers
docker rm $(docker ps -aq)

# Remove all images
docker rmi $(docker images -q)

# Remove all volumes
docker volume rm $(docker volume ls -q)

# Or use system prune
docker system prune -a --volumes -f
```

## Docker Compose Common Patterns

### Basic docker-compose.yml
```yaml
version: '3.8'

services:
  web:
    build: .
    ports:
      - "8080:80"
    environment:
      - NODE_ENV=production
    volumes:
      - ./data:/app/data
    depends_on:
      - db
    restart: unless-stopped

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_PASSWORD=secret
    volumes:
      - db-data:/var/lib/postgresql/data
    restart: unless-stopped

volumes:
  db-data:
```

### Multi-environment setup
```bash
# Production
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d

# Development
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up -d
```

## Troubleshooting

### Container won't start
```bash
# Check logs
docker logs <container-id>

# Inspect container
docker inspect <container-id>

# Try to start with interactive shell
docker run -it <image> sh
```

### Out of disk space
```bash
# Check disk usage
docker system df

# Clean up
docker system prune -a --volumes

# Remove old images
docker image prune -a --filter "until=24h"
```

### Port already in use
```bash
# Find what's using the port
lsof -i :8080
netstat -tulpn | grep 8080

# Stop the container using the port
docker ps
docker stop <container-id>
```

### Permission denied errors
```bash
# Check file permissions in container
docker exec -it <container-id> ls -la /path

# Run as root temporarily
docker exec -u root -it <container-id> sh

# Fix ownership
docker exec -u root <container-id> chown -R app:app /path
```

## Performance Tips

### Optimize image size
```dockerfile
# Use alpine images
FROM node:18-alpine

# Multi-stage builds
FROM node:18 AS builder
# ... build steps
FROM node:18-alpine AS production
COPY --from=builder /app/dist /app/dist

# Combine RUN commands
RUN apt-get update && \
    apt-get install -y package1 package2 && \
    rm -rf /var/lib/apt/lists/*

# Use .dockerignore
# Create .dockerignore file to exclude unnecessary files
```

### Speed up builds
```bash
# Use build cache
docker build --cache-from <image> -t <image> .

# Use BuildKit
DOCKER_BUILDKIT=1 docker build -t <image> .

# Parallel builds with compose
docker-compose build --parallel
```

## Security Best Practices

```dockerfile
# Don't run as root
USER nodejs

# Scan for vulnerabilities
# docker scan <image>

# Use specific versions
FROM node:18.17.0-alpine

# Don't store secrets in images
# Use secrets management instead
```

## Resources
- [Official Docker Documentation](https://docs.docker.com/)
- [Docker Hub](https://hub.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Best Practices for Writing Dockerfiles](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)
