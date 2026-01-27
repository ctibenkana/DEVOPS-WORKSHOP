# Dockerfile Solution - Module 03

This is the complete solution for the Docker containerization exercise.

## The Exercise

You were asked to create a Dockerfile for the simple-api.

## Solution

```dockerfile
# ================================================
# Multi-stage Dockerfile for Simple API
# ================================================

# Stage 1: Build
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY index.js ./

# Stage 2: Production
FROM node:18-alpine

# Labels for documentation
LABEL maintainer="your-email@example.com"
LABEL description="Simple API for DevOps Workshop"

# Security: Create non-root user
RUN addgroup -g 1001 -S appgroup && \
    adduser -S appuser -u 1001 -G appgroup

WORKDIR /app

# Copy from builder
COPY --from=builder --chown=appuser:appgroup /app/node_modules ./node_modules
COPY --from=builder --chown=appuser:appgroup /app/index.js ./
COPY --chown=appuser:appgroup package.json ./

# Switch to non-root user
USER appuser

# Document the port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:3000/health || exit 1

# Environment variables
ENV NODE_ENV=production PORT=3000

# Start the app
CMD ["node", "index.js"]
```

## Why Multi-Stage?

1. **Smaller image**: Final image doesn't include build tools
2. **Faster deploys**: Smaller images transfer faster
3. **Security**: Less software = smaller attack surface

## Key Concepts Demonstrated

| Concept | Line | Why It Matters |
|---------|------|----------------|
| Multi-stage | `FROM ... AS builder` | Smaller final image |
| Layer caching | Copy package.json first | Faster rebuilds |
| Non-root user | `USER appuser` | Security best practice |
| Health check | `HEALTHCHECK` | Container orchestration |
| Labels | `LABEL` | Documentation |

## Build and Test

```bash
# Build the image
docker build -t simple-api:latest .

# Run the container
docker run -d -p 3000:3000 --name simple-api simple-api:latest

# Test it works
curl http://localhost:3000/health

# Check the health status
docker inspect simple-api --format='{{.State.Health.Status}}'

# View logs
docker logs simple-api

# Stop and remove
docker stop simple-api && docker rm simple-api
```

## Common Mistakes

❌ Running as root (no USER instruction)
❌ Copying node_modules from host
❌ No .dockerignore file
❌ Using `npm install` instead of `npm ci`
❌ No health check
