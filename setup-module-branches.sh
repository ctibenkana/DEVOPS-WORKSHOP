#!/bin/bash
# Setup script to create module branches for the DevOps Workshop
# Run this script from the repository root after merging the main scaffolding PR

set -e

echo "Creating module branches for DevOps Workshop..."
echo "================================================"

# Array of module branches to create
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

# Module titles for README generation
declare -A module_titles=(
    ["00-setup"]="Setup"
    ["01-devops-foundations"]="DevOps Foundations"
    ["02-git-github-prs"]="Git, GitHub & Pull Requests"
    ["03-docker-registry"]="Docker & Container Registry"
    ["04-ci-github-actions"]="Continuous Integration with GitHub Actions"
    ["05-cd-jenkins-portainer"]="Continuous Delivery with Jenkins & Portainer"
    ["06-monitoring-oncall"]="Monitoring & On-Call"
    ["07-capstone"]="Capstone Project"
)

# Module descriptions
declare -A module_descriptions=(
    ["00-setup"]="Get your development environment ready and familiarize yourself with workshop tools."
    ["01-devops-foundations"]="Learn the core principles, culture, and practices that define DevOps."
    ["02-git-github-prs"]="Master version control and collaborative development workflows."
    ["03-docker-registry"]="Learn containerization and container management."
    ["04-ci-github-actions"]="Build automated CI pipelines using GitHub Actions."
    ["05-cd-jenkins-portainer"]="Implement continuous delivery and deployment automation."
    ["06-monitoring-oncall"]="Set up monitoring, alerting, and incident response practices."
    ["07-capstone"]="Apply everything you've learned in a comprehensive end-to-end project."
)

# Get current branch
current_branch=$(git branch --show-current)
echo "Current branch: $current_branch"
echo ""

# Create each module branch
for module in "${modules[@]}"; do
    echo "Creating branch: $module"
    
    # Create and switch to new branch from current branch
    git checkout -b "$module" "$current_branch"
    
    # Create MODULE_README.md with basic content
    cat > MODULE_README.md <<EOF
# Module: ${module_titles[$module]}

## Overview
${module_descriptions[$module]}

## Topics Covered
- Topic 1
- Topic 2
- Topic 3

## Prerequisites
List prerequisites from previous modules

## Learning Objectives
By the end of this module, you will:
- Objective 1
- Objective 2
- Objective 3

## Module Content
Add your module content here. This can include:
- Lecture notes
- Lab exercises
- Code examples
- Practice assignments

## Resources
All modules have access to shared resources on the main branch:
- Templates: Available in \`/templates\` directory
- Cheatsheets: Available in \`/cheatsheets\` directory

## Next Steps
Move to the next module by checking out its branch:
\`\`\`bash
git checkout <next-module-branch>
\`\`\`

## Help and Support
If you encounter issues:
1. Review the module content carefully
2. Check the shared cheatsheets and templates
3. Open an issue using the appropriate template
4. Ask in the workshop discussion channel
EOF
    
    # Stage and commit
    git add MODULE_README.md
    git commit -m "Initialize $module branch with module README"
    
    # Push branch to remote
    git push -u origin "$module"
    
    echo "✓ Branch $module created and pushed"
    echo ""
    
    # Go back to original branch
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
