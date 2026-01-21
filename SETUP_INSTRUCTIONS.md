# Module Branch Setup Instructions

## Overview
This repository uses a branch-based structure where each module is contained in its own Git branch. This provides isolated learning environments and cleaner organization.

## Automated Setup (Recommended)

Run the provided setup script to create all module branches automatically:

```bash
# Make sure you're on the main/master branch
git checkout main  # or master

# Run the setup script
./setup-module-branches.sh
```

This script will:
1. Create all 8 module branches
2. Add a MODULE_README.md to each branch
3. Push the branches to the remote repository
4. Return you to your original branch

## Manual Setup (Alternative)

If you prefer to create branches manually or need to create individual branches:

### Create a Single Module Branch

```bash
# Checkout from main branch
git checkout main

# Create and switch to new module branch
git checkout -b 00-setup

# Create module README
cat > MODULE_README.md <<'EOF'
# Module 00: Setup

## Overview
This module covers the initial setup and prerequisites for the DevOps workshop.

[Add your module content here]
EOF

# Commit and push
git add MODULE_README.md
git commit -m "Initialize 00-setup module"
git push -u origin 00-setup

# Return to main branch
git checkout main
```

### Create All Module Branches

Repeat the above process for each module:
- `00-setup`
- `01-devops-foundations`
- `02-git-github-prs`
- `03-docker-registry`
- `04-ci-github-actions`
- `05-cd-jenkins-portainer`
- `06-monitoring-oncall`
- `07-capstone`

## Module Branch Structure

Each module branch should contain:

### Required Files
- `MODULE_README.md` - Main module documentation

### Optional Files
- Lab exercises
- Example code
- Practice assignments
- Module-specific resources

### Inherited from Main Branch
All module branches automatically have access to:
- `/templates` directory - Reusable templates
- `/cheatsheets` directory - Quick reference guides
- `/.github` directory - Issue templates, PR template, workflows

## Branch Naming Convention

Follow this naming pattern:
```
<module-number>-<module-name>
```

Examples:
- `00-setup`
- `01-devops-foundations`
- `02-git-github-prs`

## Working with Module Branches

### For Instructors

1. **Add Content to a Module**
   ```bash
   git checkout 00-setup
   # Edit files, add content
   git add .
   git commit -m "Add lecture notes"
   git push origin 00-setup
   ```

2. **Update Multiple Modules**
   ```bash
   # Update templates (affects all modules)
   git checkout main
   # Edit templates
   git add templates/
   git commit -m "Update Dockerfile template"
   git push origin main
   
   # Module branches inherit from main
   ```

### For Students

1. **Access a Module**
   ```bash
   git checkout 00-setup
   # Work through module content
   ```

2. **Create Your Solution Branch**
   ```bash
   # Create a personal branch from module branch
   git checkout 00-setup
   git checkout -b yourname/00-setup-solution
   # Work on exercises
   git push origin yourname/00-setup-solution
   # Create PR to submit
   ```

3. **Move to Next Module**
   ```bash
   git checkout 01-devops-foundations
   ```

## Updating Shared Resources

Shared resources (templates, cheatsheets) live on the main branch:

```bash
git checkout main
# Update shared resources
git add templates/ cheatsheets/
git commit -m "Update shared resources"
git push origin main
```

All module branches can access these shared resources.

## Branch Protection Rules

Consider setting up branch protection for:
- Main branch - Require PR reviews
- Module branches - Prevent force pushes
- Require status checks before merging

## Troubleshooting

### Branch Already Exists
```bash
# If branch exists locally
git branch -D 00-setup

# If branch exists remotely
git push origin --delete 00-setup
```

### Can't Push Branch
```bash
# Check remote
git remote -v

# Verify authentication
git push -u origin 00-setup
```

### Access Shared Resources from Module Branch
```bash
# Shared resources are automatically available
git checkout 00-setup
ls templates/       # Templates accessible
ls cheatsheets/     # Cheatsheets accessible
```

## Best Practices

1. **Keep Main Branch Clean**
   - Only shared resources on main
   - No module-specific content

2. **Module Isolation**
   - Each module is self-contained
   - Students work in isolated environments

3. **Regular Updates**
   - Update shared resources as needed
   - Module branches inherit automatically

4. **Documentation**
   - Each module has clear README
   - Include learning objectives
   - Provide next steps

## Verification

After running setup, verify all branches exist:

```bash
# List all remote branches
git branch -r

# Should see:
# origin/00-setup
# origin/01-devops-foundations
# origin/02-git-github-prs
# origin/03-docker-registry
# origin/04-ci-github-actions
# origin/05-cd-jenkins-portainer
# origin/06-monitoring-oncall
# origin/07-capstone
```

## Next Steps

After setting up module branches:
1. Add content to each module branch
2. Set up branch protection rules
3. Update main README with branch information
4. Inform students about the branch structure

## Questions?

If you have questions about the branch structure:
- Review the main README.md
- Check the repository documentation
- Open an issue for clarification
