# Git Commands Cheatsheet

## Essential Git Commands for Daily Work

### Configuration
```bash
# Set your identity
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Check your configuration
git config --list

# Set default branch name
git config --global init.defaultBranch main
```

### Repository Setup
```bash
# Initialize a new repository
git init

# Clone an existing repository
git clone <repository-url>
git clone <repository-url> <directory-name>

# Clone with specific branch
git clone -b <branch-name> <repository-url>
```

### Basic Workflow
```bash
# Check repository status
git status

# Stage changes
git add <file>                    # Stage specific file
git add .                         # Stage all changes
git add -p                        # Stage changes interactively

# Commit changes
git commit -m "Commit message"
git commit -am "Message"          # Stage and commit tracked files
git commit --amend                # Amend last commit

# Push changes
git push                          # Push to tracked remote branch
git push origin <branch>          # Push to specific branch
git push -u origin <branch>       # Push and set upstream
```

### Branching
```bash
# List branches
git branch                        # Local branches
git branch -r                     # Remote branches
git branch -a                     # All branches

# Create branch
git branch <branch-name>
git checkout -b <branch-name>     # Create and switch
git switch -c <branch-name>       # Modern alternative

# Switch branches
git checkout <branch-name>
git switch <branch-name>          # Modern alternative

# Delete branch
git branch -d <branch-name>       # Delete local branch (safe)
git branch -D <branch-name>       # Force delete local branch
git push origin --delete <branch> # Delete remote branch

# Rename branch
git branch -m <old-name> <new-name>
git branch -m <new-name>          # Rename current branch
```

### Remote Management
```bash
# View remotes
git remote -v

# Add remote
git remote add <name> <url>

# Remove remote
git remote remove <name>

# Fetch from remote
git fetch origin                  # Fetch all branches
git fetch origin <branch>         # Fetch specific branch

# Pull changes
git pull                          # Fetch and merge
git pull --rebase                 # Fetch and rebase
git pull origin <branch>          # Pull specific branch
```

### Viewing History
```bash
# View commit history
git log
git log --oneline                 # Compact view
git log --graph                   # Show branch graph
git log --all --graph --oneline   # Full graph
git log -n 5                      # Last 5 commits
git log --author="Name"           # Filter by author
git log --since="2 weeks ago"     # Filter by date

# Show specific commit
git show <commit-hash>

# View changes
git diff                          # Working directory vs staging
git diff --staged                 # Staging vs last commit
git diff <branch1> <branch2>      # Compare branches
git diff <commit1> <commit2>      # Compare commits
```

### Undoing Changes
```bash
# Discard changes in working directory
git restore <file>                # Modern way
git checkout -- <file>            # Old way

# Unstage changes
git restore --staged <file>       # Modern way
git reset HEAD <file>             # Old way

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1

# Revert a commit (creates new commit)
git revert <commit-hash>

# Discard all local changes
git reset --hard HEAD
```

### Stashing
```bash
# Save changes temporarily
git stash
git stash save "Description"

# List stashes
git stash list

# Apply stash
git stash apply                   # Keep stash in list
git stash pop                     # Apply and remove from list
git stash apply stash@{0}         # Apply specific stash

# Drop stash
git stash drop stash@{0}
git stash clear                   # Remove all stashes
```

### Merging
```bash
# Merge branch into current branch
git merge <branch-name>

# Abort merge (if conflicts)
git merge --abort

# Continue merge after resolving conflicts
git merge --continue
```

### Rebasing
```bash
# Rebase current branch onto another
git rebase <branch-name>

# Interactive rebase (last 3 commits)
git rebase -i HEAD~3

# Abort rebase
git rebase --abort

# Continue rebase after resolving conflicts
git rebase --continue
```

### Tags
```bash
# List tags
git tag

# Create tag
git tag <tag-name>
git tag -a <tag-name> -m "Message"  # Annotated tag

# Push tags
git push origin <tag-name>
git push origin --tags             # Push all tags

# Delete tag
git tag -d <tag-name>              # Local
git push origin --delete <tag-name> # Remote
```

### Cherry-pick
```bash
# Apply specific commit to current branch
git cherry-pick <commit-hash>

# Cherry-pick multiple commits
git cherry-pick <commit1> <commit2>

# Abort cherry-pick
git cherry-pick --abort
```

### Cleaning
```bash
# Show what would be removed
git clean -n

# Remove untracked files
git clean -f

# Remove untracked files and directories
git clean -fd

# Remove ignored files too
git clean -fdx
```

### Troubleshooting
```bash
# Find when a bug was introduced
git bisect start
git bisect bad                    # Current commit is bad
git bisect good <commit>          # Known good commit
# Git will checkout commits for you to test
git bisect good                   # If commit is good
git bisect bad                    # If commit is bad
git bisect reset                  # Exit bisect

# Find who changed a line
git blame <file>

# Show commit that introduced a change
git log -S "string to search"

# Recover deleted branch
git reflog                        # Find commit hash
git checkout -b <branch> <hash>   # Recreate branch
```

### Advanced Tips
```bash
# Create alias
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.st status
git config --global alias.last 'log -1 HEAD'

# Better log format
git config --global alias.lg "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"

# Save credentials (use with caution)
git config --global credential.helper cache
git config --global credential.helper 'cache --timeout=3600'
```

## Git Workflow Best Practices

### Commit Messages
```
<type>: <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

**Example:**
```
feat: add user authentication

Implement JWT-based authentication with refresh tokens.
Added login and logout endpoints.

Closes #123
```

### Branch Naming
```
<type>/<ticket-id>-<short-description>
```

**Examples:**
- `feature/AUTH-123-user-login`
- `bugfix/API-456-fix-null-pointer`
- `hotfix/PROD-789-critical-security`

### Pull Request Workflow
1. Create feature branch from `main`
2. Make changes and commit
3. Push branch to remote
4. Create pull request
5. Address review comments
6. Merge when approved
7. Delete feature branch

## Common Scenarios

### Fixing a mistake in the last commit
```bash
# Make the fix
git add <fixed-files>
git commit --amend --no-edit
git push --force-with-lease
```

### Updating feature branch with main
```bash
git checkout feature-branch
git fetch origin
git rebase origin/main
# Resolve conflicts if any
git push --force-with-lease
```

### Resolving merge conflicts
```bash
# Conflicts occurred during merge/rebase
git status                        # See conflicted files
# Edit files to resolve conflicts
git add <resolved-files>
git merge --continue              # If merging
git rebase --continue             # If rebasing
```

### Squashing commits before merge
```bash
git rebase -i HEAD~3              # Squash last 3 commits
# Change 'pick' to 'squash' for commits to squash
# Save and edit commit message
git push --force-with-lease
```

## Emergency Commands

### Undo last push (use with extreme caution!)
```bash
git reset --hard HEAD~1
git push --force-with-lease
```

### Recover lost commits
```bash
git reflog
git checkout <lost-commit-hash>
git checkout -b recovered-branch
```

### Remove sensitive data
```bash
# Remove file from all history
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch <path-to-sensitive-file>" \
  --prune-empty --tag-name-filter cat -- --all

# Or use git-filter-repo (recommended)
git filter-repo --path <path-to-sensitive-file> --invert-paths
```

## Resources
- [Official Git Documentation](https://git-scm.com/doc)
- [GitHub Git Cheat Sheet](https://education.github.com/git-cheat-sheet-education.pdf)
- [Interactive Git Tutorial](https://learngitbranching.js.org/)
- [Git Flight Rules](https://github.com/k88hudson/git-flight-rules)
