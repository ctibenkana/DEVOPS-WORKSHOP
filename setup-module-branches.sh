#!/bin/bash
# Setup script to create module branches for the DevOps Workshop
# Run this script from the repository root after merging the main scaffolding PR
#
# Each branch is SELF-CONTAINED with only relevant files for that module.
# This keeps students focused and avoids confusion from unrelated content.

set -e

echo "Creating module branches for DevOps Workshop..."
echo "================================================"

BASE_BRANCH="${BASE_BRANCH:-copilot/setup-workshop-repo-structure}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "Base branch: $BASE_BRANCH"
echo "Script directory: $SCRIPT_DIR"
echo ""

if ! git show-ref --verify --quiet "refs/heads/$BASE_BRANCH"; then
    echo "Base branch $BASE_BRANCH not found locally. Fetching from origin..."
    git fetch origin "$BASE_BRANCH":"$BASE_BRANCH"
fi

echo "Checking out base branch $BASE_BRANCH for branch creation..."
git checkout "$BASE_BRANCH"
echo ""

# ================================================
# FETCH simple-api ONCE from base branch
# ================================================
echo "Fetching simple-api from $BASE_BRANCH..."
git checkout "$BASE_BRANCH" -- simple-api 2>/dev/null || true
SIMPLE_API_TEMP="/tmp/devops-workshop-simple-api-$$"
if [ -d "simple-api" ]; then
    mkdir -p "$SIMPLE_API_TEMP"
    cp -r simple-api/* "$SIMPLE_API_TEMP/"
    echo "✓ simple-api cached to temp: $SIMPLE_API_TEMP"
else
    echo "⚠ simple-api not found in base branch"
fi
echo ""

# ================================================
# HELPER FUNCTION: Delete existing branch
# ================================================
delete_branch_if_exists() {
    local branch="$1"
    if git show-ref --verify --quiet "refs/heads/$branch"; then
        echo "Deleting existing local branch $branch"
        git branch -D "$branch"
    fi
    if git ls-remote --heads origin "$branch" 2>/dev/null | grep -q "$branch"; then
        echo "Deleting existing remote branch origin/$branch"
        git push origin --delete "$branch" || true
    fi
}

# ================================================
# MODULE 00: SETUP
# ================================================
create_module_00() {
    local module="00-setup"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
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
EOF

    cat > verify-setup.sh <<'SCRIPT'
#!/bin/bash
echo "DevOps Workshop - Setup Verification"
echo "====================================="

check() {
    if $1 &>/dev/null; then echo "✅ $2"; else echo "❌ $2"; fi
}

check "git --version" "Git installed"
check "docker --version" "Docker installed"
check "docker info" "Docker running"
check "node --version" "Node.js installed"

echo ""
ssh -T git@github.com 2>&1 | grep -q "successfully" && echo "✅ GitHub SSH" || echo "⚠️  Check GitHub SSH"
SCRIPT
    chmod +x verify-setup.sh

    git add MODULE_README.md verify-setup.sh
    git commit -m "Initialize 00-setup with verification script"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 01: DEVOPS FOUNDATIONS
# ================================================
create_module_01() {
    local module="01-devops-foundations"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 01: DevOps Foundations

## Purpose
Understand DevOps culture, practices, and metrics.

## Topics
- DevOps philosophy and DORA metrics
- CI/CD overview
- Blameless postmortem culture

## Exercises
1. **Team Assessment** - Evaluate against DORA metrics
2. **Postmortem Practice** - Write improvement recommendations
3. **Value Stream Mapping** - Map code to production flow

## Resources
Access templates: `git checkout main` → `templates/postmortem-template.md`

## Working with Branches
Next module: `git checkout 02-git-github-prs`

## Next Steps
Complete exercises, then move to Module 02.
EOF

    mkdir -p exercises && touch exercises/.gitkeep
    git add MODULE_README.md exercises/
    git commit -m "Initialize 01-devops-foundations"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 02: GIT, GITHUB & PRS
# ================================================
create_module_02() {
    local module="02-git-github-prs"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 02: Git, GitHub & Pull Requests

## Purpose
Practice branching, PRs, code review, and conflict resolution.

## Topics
- Git branching strategies
- Writing effective PRs
- Code review best practices
- Merge conflict resolution

## Exercises
1. **Write a Good PR** - Use the PR template
2. **Code Review** - Review a teammate's PR
3. **Resolve Conflicts** - Create and resolve a merge conflict

## Resources
- `git checkout main` → `cheatsheets/git-commands.md`
- `git checkout main` → `cheatsheets/bad-pr-examples.md` (Day 2 teaching material)
- `git checkout main` → `lab-solutions/02-git-github-prs/` (if stuck)

## Working with Branches
Next module: `git checkout 03-docker-registry`
EOF

    git add MODULE_README.md
    git commit -m "Initialize 02-git-github-prs"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 03: DOCKER & CONTAINER REGISTRY
# ================================================
create_module_03() {
    local module="03-docker-registry"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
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
EOF

    # Copy simple-api from temp cache
    if [ -d "$SIMPLE_API_TEMP" ]; then
        cp -r "$SIMPLE_API_TEMP" simple-api
    fi

    git add MODULE_README.md
    [ -d simple-api ] && git add simple-api/
    git commit -m "Initialize 03-docker-registry with simple-api"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 04: CI WITH GITHUB ACTIONS
# ================================================
create_module_04() {
    local module="04-ci-github-actions"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 04: CI with GitHub Actions

## Purpose
Build automated CI pipelines that test and build on every push.

## Topics
- GitHub Actions workflow syntax
- Triggers and events
- Secrets management
- Artifact handling

## Exercises
1. **Create CI Workflow** - `.github/workflows/ci.yml`
2. **Add Status Badge** - Show build status in README
3. **Cache Dependencies** - Improve build speed

## Resources
- `simple-api/` - Application with tests (included)
- `git checkout main` → `templates/workflow-starter.yml`
- `git checkout main` → `lab-solutions/04-ci-github-actions/` (if stuck)

## Working with Branches
Next module: `git checkout 05-cd-jenkins-portainer`
EOF

    if [ -d "$SIMPLE_API_TEMP" ]; then
        cp -r "$SIMPLE_API_TEMP" simple-api
    fi

    git add MODULE_README.md
    [ -d simple-api ] && git add simple-api/
    git commit -m "Initialize 04-ci-github-actions"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 05: CD WITH JENKINS & PORTAINER
# ================================================
create_module_05() {
    local module="05-cd-jenkins-portainer"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 05: CD with Jenkins & Portainer

## Purpose
Deploy applications using Jenkins pipelines and Portainer.

## Topics
- Jenkins pipeline syntax
- Multi-environment deployments
- Blue-green deployments
- Rollback procedures

## Exercises
1. **Create Jenkinsfile** - Build and deploy pipeline
2. **Deploy to Staging** - Use Portainer
3. **Blue-Green Deployment** - Zero-downtime deploy

## Resources
- `simple-api/` - Application to deploy (included)
- `git checkout main` → `templates/Jenkinsfile-starter`
- `git checkout main` → `lab-solutions/05-cd-jenkins-portainer/` (if stuck)

## Working with Branches
Next module: `git checkout 06-monitoring-oncall`
EOF

    if [ -d "$SIMPLE_API_TEMP" ]; then
        cp -r "$SIMPLE_API_TEMP" simple-api
    fi

    git add MODULE_README.md
    [ -d simple-api ] && git add simple-api/
    git commit -m "Initialize 05-cd-jenkins-portainer"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 06: MONITORING & ON-CALL
# ================================================
create_module_06() {
    local module="06-monitoring-oncall"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 06: Monitoring & On-Call

## Purpose
Set up monitoring, alerting, and incident response.

## Topics
- Prometheus metrics
- Grafana dashboards
- Alertmanager
- Incident response

## Exercises
1. **Configure Prometheus** - Scrape `/metrics` endpoint
2. **Create Dashboard** - Grafana for request rate/latency
3. **Set Up Alerts** - Error rate and downtime alerts
4. **Incident Drill** - Respond to simulated incident

## Resources
- `simple-api/` - Has /metrics endpoint (included)
- `monitoring/prometheus.yml` - Starter config (included)
- `git checkout main` → `cheatsheets/oncall-first-10-minutes.md`
- `git checkout main` → `cheatsheets/chaos-injection-scenarios.md`
- `git checkout main` → `lab-solutions/06-monitoring-oncall/` (if stuck)

## Working with Branches
Next module: `git checkout 07-capstone`
EOF

    if [ -d "$SIMPLE_API_TEMP" ]; then
        cp -r "$SIMPLE_API_TEMP" simple-api
    fi

    mkdir -p monitoring
    cat > monitoring/prometheus.yml <<'PROM'
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: 'simple-api'
    static_configs:
      - targets: ['localhost:3000']
    metrics_path: /metrics
PROM

    git add MODULE_README.md monitoring/
    [ -d simple-api ] && git add simple-api/
    git commit -m "Initialize 06-monitoring-oncall"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MODULE 07: CAPSTONE PROJECT
# ================================================
create_module_07() {
    local module="07-capstone"
    echo "Creating branch: $module"
    
    delete_branch_if_exists "$module"
    git checkout -b "$module" "$BASE_BRANCH"
    
    cat > MODULE_README.md <<'EOF'
# Module 07: Capstone Project

## Purpose
Combine modules 01-06 into a production-ready deployment.

## Requirements Checklist
- [ ] Feature branch workflow with PRs
- [ ] Multi-stage Dockerfile with health check
- [ ] CI pipeline running tests on every PR
- [ ] CD pipeline with staging → production
- [ ] Prometheus + Grafana monitoring
- [ ] At least 2 alerts configured
- [ ] README + runbook documentation

## 🔥 The Chaos Challenge

During your demo, expect **chaos injection**:
1. An unexpected failure will occur
2. You must diagnose using your monitoring
3. A SECOND failure may occur mid-recovery
4. Tests prioritization under pressure

Prepare: `git checkout main` → `cheatsheets/chaos-injection-scenarios.md`

## Presentation (10 minutes)
1. Architecture overview
2. CI/CD pipeline demo
3. Monitoring walkthrough
4. Live incident response (chaos!)
5. Lessons learned

## Resources
- `simple-api/` - Your application (included)
- `git checkout main` → `templates/presentation-template.md`
- `git checkout main` → `lab-solutions/07-capstone/` (reference implementation)

## Grading
| Component | Points |
|-----------|--------|
| CI/CD pipeline | 25 |
| Containerization | 20 |
| Monitoring/alerting | 20 |
| Documentation | 15 |
| Chaos response | 20 |
EOF

    if [ -d "$SIMPLE_API_TEMP" ]; then
        cp -r "$SIMPLE_API_TEMP" simple-api
    fi

    git add MODULE_README.md
    [ -d simple-api ] && git add simple-api/
    git commit -m "Initialize 07-capstone with chaos challenge"
    git push -u origin "$module"
    echo "✓ Branch $module created"
    git checkout "$BASE_BRANCH"
}

# ================================================
# MAIN EXECUTION
# ================================================

create_module_00
create_module_01
create_module_02
create_module_03
create_module_04
create_module_05
create_module_06
create_module_07

echo ""
echo "================================================"
echo "All module branches created!"
echo ""
echo "Branch structure:"
echo "  - Each branch is SELF-CONTAINED"
echo "  - Only relevant files for that module"
echo "  - Minimal MODULE_README.md"
echo ""
echo "Available branches:"
echo "  - 00-setup"
echo "  - 01-devops-foundations"
echo "  - 02-git-github-prs"
echo "  - 03-docker-registry"
echo "  - 04-ci-github-actions"
echo "  - 05-cd-jenkins-portainer"
echo "  - 06-monitoring-oncall"
echo "  - 07-capstone"
echo ""
echo "Shared resources on main:"
echo "  - templates/"
echo "  - cheatsheets/"
echo "  - lab-solutions/"
echo "  - simple-api/"
echo ""
echo "Cleaning up temp cache..."
rm -rf "$SIMPLE_API_TEMP"
echo "Done!"
