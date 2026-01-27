# Module 03: Docker & Container Registry

## Purpose
Build, run, and push container images for simple-api.

## Topics
- Dockerfile fundamentals
- Multi-stage builds
- Container security
- Registry operations

## Exercises
1. **Write a Dockerfile** - Create multi-stage build for simple-api
2. **Build and Run** - `docker build -t simple-api . && docker run -p 3000:3000 simple-api`
3. **Push to Registry** - Push to ghcr.io

## Resources
- `simple-api/` - Application to containerize (included in this branch)
- `git checkout main` → `cheatsheets/docker-commands.md`
- `git checkout main` → `lab-solutions/03-docker-registry/` (if stuck)

## Working with Branches
Next module: `git checkout 04-ci-github-actions`
