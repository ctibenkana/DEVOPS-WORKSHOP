#!/bin/bash
# Setup script to create module branches for the DevOps Workshop
# Run this script from the repository root after merging the main scaffolding PR

set -e

echo "Creating module branches for DevOps Workshop..."
echo "================================================"

modules=(
    "00-setup"
    "01-devops-foundations"
    "02-git-github-prs"
    "03-docker-registry"
    "04-ci-github-actions"
    "05-cd-jenkins-portainer"
    "06-monitoring-oncall"
    "07-capstone"
)

module_titles=(
'Setup'
'DevOps Foundations'
'Git, GitHub & Pull Requests'
'Docker & Container Registry'
'Continuous Integration with GitHub Actions'
'Continuous Delivery with Jenkins & Portainer'
'Monitoring & On-Call'
'Capstone Project'
)

module_descriptions=(
'Document every step needed to make the workshop repository and local workstation ready for contribution.'
'Introduce the culture, practices, and metrics that make DevOps teams effective in modern organizations.'
'Practice collaborative Git workflows that depend on branching, pull requests, and code review.'
'Build and store container images while learning how registries manage immutable artifacts.'
'Design and ship repeatable GitHub Actions workflows that verify each change automatically.'
'Wire Jenkins and Portainer together so teams can push deployments from a central control plane.'
'Stand up monitoring, alerting, and on-call protocols that keep the platform observable and reliable.'
'Combine the previous modules into an end-to-end project that spans coding, CI/CD, and operations.'
)

module_purpose=(
'This branch captures the baseline tooling, configuration, and verification scripts every student must finish before moving on.'
'This branch chronicles the DevOps principles and team rituals guiding the workshop exercises.'
'This branch is reserved for the collaboration labs and docs that teach GitHub workflows and pull requests.'
'This branch contains the containerization exercises alongside registry uploads that reinforce Docker fundamentals.'
'This branch stores GitHub Actions templates, verification scripts, and documentation for automated CI.'
'This branch holds Jenkins + Portainer deployment examples so teams can safely promote builds.'
'This branch captures monitoring dashboards, instrumentation guides, and incident response checklists.'
'This branch is the capstone stage where teams combine delivery, infrastructure, and monitoring artifacts into a real-world project.'
)

module_topics=(
'- Verify git, SSH, and toolchain versions
- Configure workspace shortcuts and helpers
- Validate access to workshop repositories'
'- Study DevOps culture, ITSM, and metrics
- Practice collaboration and blameless postmortems
- Explore system resilience and continuous feedback'
'- Review git branching models and pull request polish
- Exercise GitHub issue tracking and review policies
- Script collaborative merges and conflict resolutions'
'- Build Dockerfiles for the provided services
- Push images to the shared registry
- Reuse templates from `/templates` to keep manifests consistent'
'- Author GitHub Actions workflows for build/test cycles
- Use reusable actions and secrets management
- Run linting, unit, and integration suites automatically'
'- Configure Jenkins pipelines that consume artifacts from module 04
- Deploy to Portainer-managed hosts
- Automate rollbacks and health checks'
'- Instrument services with Prometheus exporters
- Send alerts to the configured on-call rotation
- Document runbook steps for incident commanders'
'- Combine Git, CI, CD, and monitoring from earlier modules
- Deliver a working application to production staging
- Capture lessons learned in a final retrospective'
)

module_prerequisites=(
'- Fresh checkout of the workshop repo
- GitHub access and SSH key configured
- Local machine meets prerequisites listed in `README.md`'
'- Completion of module 00 setup
- A working terminal with GitHub CLI
- Review the DevOps fundamentals reading pack'
'- Module 01 understanding of DevOps culture
- Module 00 environment verified
- GitHub teammate assigned to review your work'
'- Module 02 Git/GitHub branch created
- Docker installed and `docker login` already configured
- Ability to inspect container manifests'
'- Module 03 container images pushed
- GitHub Actions runner status checked
- Secrets and credentials stored securely'
'- Module 04 CI pipelines passing
- Module 05 deployment environment configured
- Portainer access granted to the study team'
'- Module 05 pipelines and deployments in master
- Monitoring exporters already instrumented
- Incident channel subscription verified'
'- Every previous module branch explored
- Ops history documented from earlier labs
- Capstone project charter filled'
)

module_objectives=(
'- Automate workspace verification tasks
- Create a shared `.env` template for other modules
- Equip students to start their first branch confidently'
'- Describe DevOps principles and how they tie to measurable outcomes
- Identify three collaboration rituals and why they matter
- Record cultural best practices for the cohort'
'- Complete pull requests that follow the branching rules
- Use GitHub reviews to improve code quality
- Resolve merge conflicts without losing intent'
'- Produce container images that match the lab artifacts
- Push to the registry with meaningful tags
- Verify pulled images run cleanly'
'- Ship CI workflows that guard the branch
- Surface lint/test results inside PRs
- Keep workflow secrets secure'
'- Use Jenkins pipelines to orchestrate deployments
- Deploy artifacts to Portainer-managed hosts
- Demonstrate rollback and health-check procedures'
'- Set up dashboards that monitor service health
- Alert a simulated outage and document the response
- Keep an on-call log for every incident'
'- Assemble a production-like service with CI/CD and monitoring
- Validate the delivery pipeline from commit to deployment
- Reflect on operational learnings in a final write-up'
)

module_content=(
'- Step-by-step install scripts for required tools
- Shared aliases, functions, and lint hooks
- Module README that confirms prerequisites for the rest of the workshop'
'- Exercises that compare DevOps outcomes across teams
- Discussion prompts covering culture and empathy
- Guided readings that reinforce modern delivery models'
'- Hands-on labs that create GitHub issues and PRs
- Code samples demonstrating branching strategies
- Checklists for reviewing incoming contributions'
'- Sample Dockerfiles for the services in this repo
- Registry walkthrough that shows tagging and pushing
- Troubleshooting tips when images fail to start'
'- CI templates that run tests suite-wide
- Documentation for reusable actions and matrix builds
- Examples of GitHub Actions secrets and environment files'
'- Jenkinsfile examples that deploy from a release bucket
- Portainer job definitions that represent blue/green workflows
- Docs for retry logic and health-check assertions'
'- Prometheus job configs and Grafana dashboards
- Alertmanager rules that trigger on specific thresholds
- Postmortem template for documenting outages'
'- Capstone README describing the final project
- Integration tests that span services and delivery pipelines
- Retrospective notes that capture improvements and learnings'
)

current_branch=$(git branch --show-current)
echo "Current branch: $current_branch"
echo ""

module_count=${#modules[@]}

for (( idx=0; idx<module_count; idx++ )); do
    module="${modules[idx]}"
    module_title="${module_titles[idx]}"
    module_description="${module_descriptions[idx]}"
    module_purpose_entry="${module_purpose[idx]}"
    module_topics_entry="${module_topics[idx]}"
    module_prerequisites_entry="${module_prerequisites[idx]}"
    module_objectives_entry="${module_objectives[idx]}"
    module_content_entry="${module_content[idx]}"

    echo "Creating branch: $module"

    if git show-ref --verify --quiet "refs/heads/$module"; then
        echo "Deleting existing local branch $module"
        git branch -D "$module"
    fi

    if git ls-remote --heads origin "$module" | grep -q "$module"; then
        echo "Deleting existing remote branch origin/$module"
        git push origin --delete "$module"
    fi

    git checkout -b "$module" "$current_branch"
    
    cat > MODULE_README.md <<README
# Module: ${module_title}

## Branch Purpose
${module_purpose_entry}

## Overview
${module_description}

## Topics Covered
${module_topics_entry}

## Prerequisites
${module_prerequisites_entry}

## Learning Objectives
${module_objectives_entry}

## Module Content
${module_content_entry}

## Resources
All modules share the same repository-wide resources:
- Templates: Available in `/templates` directory
- Cheatsheets: Available in `/cheatsheets` directory
- Workshop guidance: See `SETUP_INSTRUCTIONS.md`

## Next Steps
Iterate on your module's docs, labs, and automation here. Once validated, push and open a PR toward the next module branch.

## Help and Support
If you run into issues:
1. Review this README plus the referenced cheatsheets.
2. Search existing issues before opening a new one.
3. Open an issue with the branch name and context when you need help.
4. Pair with a teammate or instructor if you hit a blocker.
README
    
    git add MODULE_README.md
    git commit -m "Initialize $module branch with module README"
    git push -u origin "$module"

    echo "✓ Branch $module created and pushed"
    echo ""

    git checkout "$current_branch"
done

echo "================================================"
echo "All module branches created successfully!"
echo ""
echo "Students can now access modules using:"
echo "  git checkout <module-branch-name>"
echo ""
echo "Available branches:"
for module in "${modules[@]}"; do
    echo "  - $module"
done
