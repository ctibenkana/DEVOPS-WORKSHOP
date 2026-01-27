# Module Branch Setup Instructions

## Overview
This repository uses a branch-based structure where each module is contained in its own Git branch. Each branch is **self-contained** with only the files relevant to that module.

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
2. Add only relevant files to each branch (self-contained)
3. Copy simple-api to modules that need it (03-07)
4. Push the branches to the remote repository
5. Return you to your original branch

## What Gets Created

| Branch | Key Files |
|--------|-----------|
| `00-setup` | `MODULE_README.md`, `verify-setup.sh` |
| `01-devops-foundations` | `MODULE_README.md`, `exercises/` |
| `02-git-github-prs` | `MODULE_README.md` |
| `03-docker-registry` | `MODULE_README.md`, `simple-api/` |
| `04-ci-github-actions` | `MODULE_README.md`, `simple-api/` |
| `05-cd-jenkins-portainer` | `MODULE_README.md`, `simple-api/` |
| `06-monitoring-oncall` | `MODULE_README.md`, `simple-api/`, `monitoring/` |
| `07-capstone` | `MODULE_README.md`, `simple-api/` |

## Shared Resources (Main Branch)

These are always available and can be accessed from any module:

```bash
git checkout main
ls templates/      # Dockerfile, workflow, Jenkinsfile starters
ls cheatsheets/    # Git, Docker, on-call, bad PRs, chaos scenarios
ls lab-solutions/  # Solutions for each module (pacing support)
ls simple-api/     # The training application
```

## Working with Module Branches

### For Students

1. **Access a Module**
   ```bash
   git checkout 00-setup
   # Work through module content
   ```

2. **Access Shared Resources**
   ```bash
   git checkout main
   cat cheatsheets/docker-commands.md
   # Or copy: cp templates/dockerfile-starter ./Dockerfile
   ```

3. **Move to Next Module**
   ```bash
   git checkout 01-devops-foundations
   ```

### For Instructors

1. **Add Content to a Module**
   ```bash
   git checkout 00-setup
   # Edit files
   git add . && git commit -m "Add exercise"
   git push origin 00-setup
   ```

2. **Reveal Lab Solutions**
   Solutions are on main branch. Students access when needed:
   ```bash
   git checkout main
   cat lab-solutions/03-docker-registry/dockerfile-solution.md
   ```

## Updating Shared Resources

Shared resources live on the main branch:

```bash
git checkout main
# Update templates, cheatsheets, or lab-solutions
git add .
git commit -m "Update shared resources"
git push origin main
```

Students access these by checking out main branch.

## Troubleshooting

### Branch Already Exists
```bash
git branch -D 00-setup            # Delete local
git push origin --delete 00-setup  # Delete remote
```

### Can't Access Shared Resources
```bash
git checkout main
ls templates/    # Should show templates
git checkout -   # Return to previous branch
```

## Best Practices

1. **Keep branches focused** - Only files needed for that module
2. **Use main for shared content** - Templates, cheatsheets, solutions
3. **Small MODULE_README.md** - Minimal, actionable instructions
4. **Lab solutions available** - Not cheating, it's pacing management

## Verification

After running setup, verify all branches exist:

```bash
git branch -r | grep -E '(00|01|02|03|04|05|06|07)-'
```

## Questions?

Open an issue for clarification or check the main README.md.
