# Module 00: Setup

## Purpose
Prepare your workstation for the DevOps workshop.

## Prerequisites
- GitHub account with SSH key configured
- macOS, Linux, or Windows with WSL
- 8GB RAM minimum

## Installation Checklist

### 1. Git
```bash
git --version  # Should be 2.30+
```

### 2. Docker
```bash
docker --version  # Should be 20.10+
docker run hello-world
```

### 3. Node.js
```bash
node --version  # Should be 18+
npm --version
```

## Verification
Run `./verify-setup.sh` - all checks should pass.

## Working with Branches

Switch modules: `git checkout 01-devops-foundations`
Access templates: `git checkout main`

## Next Steps
Once verified: `git checkout 01-devops-foundations`
