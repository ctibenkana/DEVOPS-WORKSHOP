# ================================================
# Simple API Dockerfile - DevOps Workshop
# ================================================
# This Dockerfile packages the Simple API into a container.
# It's designed to teach Docker concepts step by step.

# ------------------------------------------------
# Stage 1: Build Stage
# ------------------------------------------------
# We use a larger image to install dependencies,
# then copy only what we need to the final image.

FROM node:18-alpine AS builder

# Set working directory inside the container
WORKDIR /app

# Copy package files first (for better layer caching)
# Docker caches each step. If package.json hasn't changed,
# npm install is skipped on rebuilds - much faster!
COPY package*.json ./

# Install only production dependencies
# --only=production skips devDependencies like jest
RUN npm ci --only=production

# Copy application source code
COPY index.js ./

# ------------------------------------------------
# Stage 2: Production Stage
# ------------------------------------------------
# Start fresh with a minimal image for production.
# This keeps our final image small and secure.

FROM node:18-alpine

# Add labels for documentation
LABEL maintainer="DevOps Workshop <devops@ucu.ac.ug>"
LABEL description="Simple API for DevOps Workshop exercises"
LABEL version="1.0.0"

# Create a non-root user for security
# Running as root in containers is a security risk
RUN addgroup -g 1001 -S appgroup && \
    adduser -S appuser -u 1001 -G appgroup

# Set working directory
WORKDIR /app

# Copy from builder stage
# --chown ensures files are owned by our non-root user
COPY --from=builder --chown=appuser:appgroup /app/node_modules ./node_modules
COPY --from=builder --chown=appuser:appgroup /app/index.js ./
COPY --chown=appuser:appgroup package.json ./

# Switch to non-root user
USER appuser

# Document which port the app uses
# This doesn't actually open the port - it's documentation
EXPOSE 3000

# Health check for container orchestration
# Docker/Kubernetes uses this to know if the app is healthy
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:3000/health || exit 1

# Set environment variables
ENV NODE_ENV=production \
    PORT=3000

# Start the application
CMD ["node", "index.js"]

# ================================================
# Build and Run Commands
# ================================================
# Build:  docker build -t simple-api .
# Run:    docker run -p 3000:3000 simple-api
# Test:   curl http://localhost:3000/health
# ================================================
