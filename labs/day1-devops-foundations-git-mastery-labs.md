# Day 1: Hands-On Labs - DevOps Foundations & Git Mastery

## Overview

This document contains three progressive hands-on labs designed for Day 1 of the DevOps workshop. Each lab builds on Git concepts and is designed to be completed during the scheduled session times.

---

## Lab 1: GitHub Flow Workflow Implementation (Session 2 - 10:45 AM - 12:15 PM)

### Duration: 75 minutes (55 min lab + 20 min discussion)

### Learning Objectives

- Implement GitHub Flow with feature branches
- Create professional pull requests with clear descriptions
- Perform code reviews and provide constructive feedback
- Understand branch protection and merge strategies

### Prerequisites

- Git installed and configured
- GitHub account
- Text editor or IDE

### Setup (10 minutes)

1. **Create a practice repository** (instructor-led or pre-created):

   ```bash
   # Clone the workshop repository
   git clone https://github.com/Uganda-Christian-University/DEVOPS-WORKSHOP.git
   cd DEVOPS-WORKSHOP

   # Create a new branch for your work. 
   # Replace <your surname> with your surname like kasasira
   git checkout -b day1-practice-<your surname>$(date +%s)
   ```
2. **Understand the repository structure**:

   - Review the README.md to understand the project
   - Identify where exercises should be added

### Activities (45 minutes)

#### Activity 1: Create a Feature Branch (15 minutes)

1. Create a feature branch with a descriptive name:

   ```bash
   git checkout -b feature/add-deployment-guide
   ```
2. Make meaningful changes:

   - Create a new file: `DEPLOYMENT_GUIDE.md`
   - Add 2-3 paragraphs about deployment best practices
   - Save and stage your changes:
     ```bash
     git add DEPLOYMENT_GUIDE.md
     git commit -m "docs: add deployment best practices guide"
     ```
3. Push your branch:

   ```bash
   git push -u origin feature/add-deployment-guide
   ```

**Success Criteria:**

- ✅ Branch created with descriptive name
- ✅ Meaningful commit message following convention (type: description)
- ✅ Changes pushed to remote

#### Activity 2: Create a Pull Request (15 minutes)

1. Open a pull request on GitHub
2. Follow this PR template:

   ```markdown
   ## Description
   Adds a deployment guide for team members to follow.

   ## Type of Change
   - [x] Documentation
   - [ ] Bug fix
   - [ ] New feature

   ## Related Issues
   Resolves #123 (if applicable)

   ## Testing
   - [x] Changes reviewed locally
   - [ ] No breaking changes

   ## Checklist
   - [x] My changes follow the style guidelines
   - [x] I have updated documentation
   - [x] Clear, descriptive commit messages
   ```
3. Assign 2-3 classmates as reviewers
4. Leave a comment asking for feedback on a specific section

**Success Criteria:**

- ✅ PR has clear description
- ✅ Reviewers assigned
- ✅ Specific feedback requested

#### Activity 3: Code Review (15 minutes)

1. **Review a peer's PR:**

   - Look for clarity and completeness
   - Suggest improvements (use "Comment", "Approve", or "Request Changes")
   - Ask at least one clarifying question
2. **Example review comments:**

   - ✅ "Great explanation of deployment stages. Can you add a note about rollback procedures?"
   - ✅ "This is clear. Consider adding a link to the runbook template for reference."
   - ✅ "Approve - well documented and follows our style guide."
3. **Address review feedback on your PR:**

   - Make requested changes on your branch
   - Commit with a clear message: `git commit -m "docs: address review feedback"`
   - Push: `git push`
   - Reply to each review comment

**Success Criteria:**

- ✅ Provided constructive feedback on peer's PR
- ✅ Addressed feedback on your own PR
- ✅ Responded to all review comments

### Discussion & Debrief (20 minutes)

Facilitate a group discussion:

- What challenges did you face during code review?
- How does this process prevent bugs and maintain quality?
- When would you use GitHub Flow vs other branching strategies?
- What commit message conventions does your team use?

### Troubleshooting Tips

- **"My branch diverged from main"** → Run `git pull origin main` then `git push`
- **"PR can't be auto-merged"** → Resolve conflicts locally, commit, and push again
- **"Branch protection rules preventing merge"** → Check if required reviews are met

---

## Lab 2: Interactive Rebase & Commit Cleanup (Session 2 - During Lab Time)

### Duration: 30 minutes (optional, can extend into break)

### Learning Objectives

- Use interactive rebase to clean up commit history
- Squash related commits together
- Reorder commits logically
- Understand when rebase is appropriate

### Prerequisites

- Completion of Lab 1 (or familiarity with feature branches)

### Setup (5 minutes)

1. Ensure you're on your feature branch:

   ```bash
   git checkout feature/add-deployment-guide
   ```
2. Create additional commits to practice with:

   ```bash
   echo "## Deployment Checklist" >> DEPLOYMENT_GUIDE.md
   git add DEPLOYMENT_GUIDE.md
   git commit -m "wip: add checklist section"

   echo "- [ ] Verify staging environment" >> DEPLOYMENT_GUIDE.md
   git add DEPLOYMENT_GUIDE.md
   git commit -m "wip: add items to checklist"

   echo "- [ ] Run smoke tests" >> DEPLOYMENT_GUIDE.md
   git add DEPLOYMENT_GUIDE.md
   git commit -m "docs: finalize deployment checklist"
   ```

### Activities (20 minutes)

#### Activity 1: Perform Interactive Rebase (15 minutes)

1. Start interactive rebase on the last 3 commits:

   ```bash
   git rebase -i HEAD~3
   ```
2. In the interactive editor, you'll see:

   ```
   pick abc1234 wip: add checklist section
   pick def5678 wip: add items to checklist
   pick ghi9012 docs: finalize deployment checklist
   ```
3. Change the middle commits to "squash":

   ```
   pick abc1234 wip: add checklist section
   squash def5678 wip: add items to checklist
   squash ghi9012 docs: finalize deployment checklist
   ```
4. Save and exit the editor (`:wq` in vim)
5. Edit the combined commit message:

   ```
   docs: add comprehensive deployment checklist

   - Add checklist section with verification items
   - Include smoke test requirements
   - Comprehensive guide for deployment process
   ```
6. Save and push with force (careful!):

   ```bash
   git push --force-with-lease
   ```

**Success Criteria:**

- ✅ Three commits squashed into one logical commit
- ✅ Clear, descriptive commit message
- ✅ PR history is clean and readable

#### Activity 2: Reorder Commits (Optional - 5 minutes)

1. If time permits, practice reordering commits:

   ```bash
   git rebase -i main
   ```
2. Reorder related commits together for logical flow
3. Practice the difference between:

   - `pick` - keep the commit
   - `reword` - keep but edit message
   - `squash` - combine with previous commit
   - `fixup` - combine but discard message

**Success Criteria:**

- ✅ Understand when and why to reorder commits
- ✅ Practice safely (on practice branches)

### Key Concepts to Emphasize

- **When to rebase:** Before merging to clean history (on feature branches)
- **Never rebase:** Shared/public branches (always creates new commits)
- **Force push safely:** Use `--force-with-lease` instead of `--force`
- **Rebase vs merge:** Rebase = clean history; merge = preserves branch history

### Troubleshooting Tips

- **"Rebase cancelled, merge conflict"** → Resolve conflicts, then `git rebase --continue`
- **"Rebase went wrong"** → Use `git reflog` to find previous state and `git reset --hard <commit>`
- **"Accidentally force-pushed"** → Check `git reflog` to recover the previous commit

---

## Lab 3: Git Error Troubleshooting Challenge (Session 3 - 12:30 PM - 1:30 PM)

### Duration: 55 minutes (50 min challenges + 5 min wrap-up)

### Learning Objectives

- Diagnose common Git errors independently
- Recover from mistakes safely
- Build confidence in troubleshooting
- Learn defensive Git practices

### Prerequisites

- Completion of Labs 1 & 2 (or basic Git proficiency)

### Setup (5 minutes)

Create a practice repository with intentional errors:

```bash
# Instructor or participant creates setup
mkdir ~/git-troubleshooting-practice
cd ~/git-troubleshooting-practice
git init

# Add initial content
echo "# Project" > README.md
git add README.md
git commit -m "Initial commit"
```

### Challenges (45 minutes)

**Instructions:** Work through the following scenarios in order. Each one has a solution guide at the end. Try to solve independently first before checking the guide.

---

### Challenge 1: Rejected Push (5 minutes)

**Scenario:** You try to push your changes but get rejected:

```
! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'origin'
hint: Updates were rejected because the remote contains work that you do not have locally.
```

**Task:**

1. Try to push a commit to main
2. Understand why it was rejected
3. Recover and push successfully

**Steps to Reproduce:**

```bash
echo "Local change" > README.md
git add README.md
git commit -m "Local update"
git push  # This will fail
```

**Solution:**

```bash
# Fetch the latest remote changes
git fetch origin

# See what changed
git log --oneline -5
git log --oneline -5 origin/main

# Integrate remote changes (merge)
git merge origin/main
# OR use rebase for cleaner history
git rebase origin/main

# Now push successfully
git push
```

**Learning:** Always fetch before pushing when working with shared repositories.

---

### Challenge 2: Merge Conflict Resolution (8 minutes)

**Scenario:** You pull changes that conflict with your local work:

```
CONFLICT (content merge): Merge conflict in README.md
Automatic merge failed; fix conflicts and then commit the result.
```

**Task:**

1. Create a merge conflict intentionally
2. View the conflict markers
3. Resolve it correctly
4. Complete the merge

**Steps to Reproduce:**

```bash
# Create and commit a change
echo "Feature from branch A" > feature.md
git add feature.md
git commit -m "Add feature A"

# Create conflicting change on another branch
git checkout -b feature-b
echo "Feature from branch B" > feature.md
git add feature.md
git commit -m "Add feature B"

# Switch back and merge (this will conflict)
git checkout main
git merge feature-b  # Conflict!
```

**Understanding Conflict Markers:**

```markdown
<<<<<<< HEAD
Feature from branch A
=======
Feature from branch B
>>>>>>> feature-b
```

**Solution:**

```bash
# Edit README.md and resolve manually
# Remove conflict markers and keep desired content:
Feature from branch A
Feature from branch B  # OR choose one

# Stage the resolved file
git add feature.md

# Complete the merge
git commit -m "Merge feature-b: resolve conflict in feature.md"

# View the result
git log --oneline --graph
```

**Learning:** Conflicts aren't errors—they're Git asking you to make a decision. Read markers carefully.

---

### Challenge 3: Wrong Branch Commit (5 minutes)

**Scenario:** You committed to `main` but should have used a feature branch:

```
✓ You committed to main, but it was for a feature
✗ This breaks the development workflow
```

**Task:**

1. Commit to main accidentally
2. Move that commit to a new feature branch
3. Reset main to its original state

**Steps to Reproduce:**

```bash
git checkout main
echo "New feature content" > new-feature.md
git add new-feature.md
git commit -m "Add new feature"  # Oops! Wrong branch!
```

**Solution:**

```bash
# See what you committed
git log --oneline -3

# Create a new branch from current position
git branch feature/my-feature

# Reset main to before the commit (using HEAD~1 = one commit back)
git reset --hard HEAD~1

# Switch to your feature branch
git checkout feature/my-feature

# Verify your changes are there
git log --oneline -3
```

**Learning:** Use `git reset --hard` carefully. Only use on commits you haven't shared yet.

---

### Challenge 4: Detached HEAD Recovery (5 minutes)

**Scenario:** You're in a detached HEAD state:

```
HEAD detached at abc1234
```

**Task:**

1. Enter detached HEAD state
2. Understand what happened
3. Recover safely

**Steps to Reproduce:**

```bash
# Check out a specific commit instead of a branch
git checkout abc1234  # Replace with actual commit from git log

# You're now in detached HEAD state
git status  # Notice: "HEAD detached at..."
```

**Solution:**

```bash
# Option 1: Return to a branch
git checkout main

# Option 2: If you made changes and want to keep them
git branch recovery-branch  # Save current position
git checkout main
git merge recovery-branch

# Option 3: Discard changes made in detached HEAD
git checkout main
git reflog  # See what was available
```

**Learning:** Detached HEAD isn't dangerous if you don't commit. If you did, create a branch to save the work.

---

### Challenge 5: Undo Last 3 Commits Safely (5 minutes)

**Scenario:** You committed 3 times but want to keep the changes without the commits:

```
✓ Keep the file changes
✗ Remove the last 3 commits
```

**Task:**

1. Make 3 commits
2. Undo them while preserving changes
3. Verify the state

**Steps to Reproduce:**

```bash
echo "Change 1" >> feature.md && git add . && git commit -m "Commit 1"
echo "Change 2" >> feature.md && git add . && git commit -m "Commit 2"
echo "Change 3" >> feature.md && git add . && git commit -m "Commit 3"
```

**Solution:**

```bash
# Use soft reset - undoes commits but keeps changes staged
git reset --soft HEAD~3

# Or reset and keep changes unstaged
git reset HEAD~3

# Verify your changes are still there
git status  # Should show modified files

# Make a new single commit with all changes
git commit -m "Combine feature work into one commit"
```

**Comparison:**

- `git reset --soft HEAD~3` → Commits removed, changes staged (ready to commit)
- `git reset HEAD~3` → Commits removed, changes unstaged (in working directory)
- `git reset --hard HEAD~3` → Commits removed, changes discarded (⚠️ cannot recover)

**Learning:** Soft resets are safe; hard resets destroy changes.

---

### Challenge 6: Resolve "Your Branch is Behind" (5 minutes)

**Scenario:** You see this message:

```
Your branch is behind 'origin/main' by 3 commits, and can be fast-forwarded.
```

**Task:**

1. Understand what "behind" means
2. Update your branch
3. Verify you're in sync

**Steps to Reproduce:**

```bash
# Someone pushed changes to remote while you were working locally
git fetch origin
git status  # Shows: "Your branch is behind..."
```

**Solution:**

```bash
# Option 1: Merge remote changes (preferred for shared branches)
git merge origin/main

# Option 2: Rebase your changes on top (cleaner history, use on feature branches)
git rebase origin/main

# Verify you're in sync
git status  # Should show: "Your branch is up to date"

# View the integrated changes
git log --oneline -5
```

**Learning:** "Behind" is normal in collaborative work. Regularly fetch/pull to stay in sync.

---

### Challenge 7: Pull with Uncommitted Changes (5 minutes)

**Scenario:** You try to pull but have uncommitted local changes:

```
error: Your local changes to 'file.md' would be overwritten by merge
```

**Task:**

1. Create uncommitted changes
2. Attempt to pull
3. Save your work and successfully pull

**Steps to Reproduce:**

```bash
echo "Uncommitted work" >> file.md
git pull  # This fails!
```

**Solution Option 1: Commit Your Work (Recommended)**

```bash
# If your changes are ready
git add .
git commit -m "Work in progress"
git pull
```

**Solution Option 2: Stash Your Work (Temporarily Save)**

```bash
# If you're not ready to commit
git stash  # Saves changes temporarily
git pull
git stash pop  # Reapply your changes
```

**Solution Option 3: Discard Uncommitted Changes**

```bash
# Only if you don't want to keep them
git checkout .  # Discard all unstaged changes
git pull
```

**Learning:** Always commit or stash before pulling from shared branches.

---

### Challenge 8: Remove Accidentally Committed Secret (5 minutes)

**Scenario:** You accidentally committed a password or API key:

```bash
git log --oneline
abc1234 Add database config with password  # ← Oops!
```

**Task:**

1. Realize a secret was committed
2. Remove it from history
3. Understand the implications

**Steps to Reproduce:**

```bash
echo "PASSWORD=super-secret-123" > .env
git add .env
git commit -m "Add environment config"  # Oops!
```

**Immediate Solution (Before Pushing):**

```bash
# Remove file from history completely
git rm --cached .env
echo ".env" >> .gitignore
git add .gitignore
git commit --amend -m "Add environment config (remove .env)"
# Don't push yet - verify first
```

**After Pushing (More Complex):**

```bash
# For shared/public repositories, you MUST:
# 1. Assume the secret is compromised
# 2. Rotate/change the password/key immediately
# 3. Use git-filter-repo or BFG Repo Cleaner (advanced)
# 4. Force push (but notify the team first!)

# Alternative: Use git revert
git revert abc1234  # Creates new commit that undoes the change
```

**Learning:** Secrets in git history are visible to everyone with repo access. Use `.gitignore` and secret managers.

---

### Challenge 9: Cherry-Pick Specific Commit (5 minutes)

**Scenario:** You need to apply a bugfix from main to a release branch:

```
Need commit abc1234 on release/v1.0 branch
```

**Task:**

1. Identify a commit to cherry-pick
2. Apply it to another branch
3. Handle any conflicts

**Steps to Reproduce:**

```bash
# Create some commits on main
git checkout main
echo "Bugfix content" >> fix.md
git add fix.md
git commit -m "Fix: resolve critical issue"

# Commit hash to remember (e.g., abc1234)
git log --oneline -1

# Switch to release branch
git checkout -b release/v1.0
git checkout main  # Then back to main
```

**Solution:**

```bash
# Get the commit hash
git log --oneline | grep "Fix:"  # e.g., abc1234

# Switch to release branch
git checkout release/v1.0

# Cherry-pick the specific commit
git cherry-pick abc1234

# If conflict, resolve it
# git add .
# git cherry-pick --continue

# Verify
git log --oneline -3
```

**Learning:** Cherry-pick copies a commit; it doesn't remove from source. Useful for selective fixes.

---

### Challenge 10: Recover from Accidental Hard Reset (5 minutes)

**Scenario:** You used `git reset --hard` and realized you made a mistake:

```
git reset --hard HEAD~5  # Oh no!
```

**Task:**

1. Simulate an accidental hard reset
2. Use reflog to find lost commits
3. Recover the previous state

**Steps to Reproduce:**

```bash
# Make several commits
git commit --allow-empty -m "Commit 1"
git commit --allow-empty -m "Commit 2"
git commit --allow-empty -m "Commit 3"

# Then accidentally reset hard
git reset --hard HEAD~2  # Oops!
git log --oneline -1    # Commits 2 and 3 are gone
```

**Solution:**

```bash
# View the reflog (reference log - history of HEAD changes)
git reflog

# You'll see something like:
# abc1234 (HEAD -> main) reset: moving to HEAD~2
# def5678 commit: Commit 3
# ghi9012 commit: Commit 2

# Recover by checking out the old commit
git checkout def5678  # Go to the state with Commit 3

# Then create a branch or reset to recover
git branch recovery-main
git reset --hard def5678

# Verify
git log --oneline -5  # Commits are back!
```

**Learning:** `git reflog` is your safety net. You can almost always recover lost commits.

---

### Wrap-Up Discussion (5 minutes)

Bring the group together:

- Which challenges were most confusing?
- What's your favorite recovery technique?
- How do you prevent these issues in your workflow?
- What will you teach your team?

**Key Takeaways:**

1. Git almost never loses data
2. `git reflog` is your recovery tool
3. Communicate with your team when using force push
4. Use branches for safety
5. Commit often and with clear messages

---

## Lab Resources & Cheatsheet

### Quick Reference: When to Use Reset/Revert

| Scenario                         | Command                                       | Result                     |
| -------------------------------- | --------------------------------------------- | -------------------------- |
| Undo commits, keep changes       | `git reset --soft HEAD~1`                   | Changes staged             |
| Undo commits, keep files changed | `git reset HEAD~1`                          | Changes unstaged           |
| Undo commits, lose changes       | `git reset --hard HEAD~1`                   | ⚠️ Changes lost          |
| Undo shared commits safely       | `git revert abc1234`                        | New commit undoing changes |
| Recover lost commits             | `git reflog` → `git reset --hard <hash>` | Recovers all commits       |

### Quick Reference: Conflict Resolution

```bash
# 1. Check status
git status

# 2. Find conflict markers in files (<<<, ===, >>>)
# 3. Edit file to resolve

# 4. Stage resolved file
git add <file>

# 5. Complete the merge
git commit -m "Resolve merge conflict in file.md"
```

### Quick Reference: Interactive Rebase

```bash
# Start interactive rebase
git rebase -i HEAD~3

# Commands in editor:
# pick - use commit
# reword - use but edit message
# squash - combine with previous
# fixup - combine but discard message
# drop - remove commit

# After editing, push (use --force-with-lease)
git push --force-with-lease
```

### Helpful Commands

```bash
# See all your recent actions
git reflog

# View what changed between branches
git log main..feature-branch

# See differences in a specific file
git diff HEAD~2 HEAD -- file.md

# Check who made changes (blame)
git blame file.md

# Search git history for a string
git log -S "search-term" -p
```

---

## Assessment Criteria

### Lab 1: GitHub Flow (25 points)

- [ ] Feature branch created with descriptive name (5 pts)
- [ ] PR includes clear description and template (5 pts)
- [ ] Provided constructive code review feedback (5 pts)
- [ ] Addressed review feedback with new commits (5 pts)
- [ ] PR successfully merged with clean history (5 pts)

### Lab 2: Interactive Rebase (15 points)

- [ ] Successfully performed interactive rebase (8 pts)
- [ ] Commits squashed logically with clear messages (7 pts)

### Lab 3: Troubleshooting (25 points)

- [ ] Completed at least 7 of 10 challenges (15 pts)
- [ ] Solved challenges with minimal hints (7 pts)
- [ ] Understood concepts not just commands (3 pts)

### Participation & Discussion (10 points)

- [ ] Actively participated in group discussions (5 pts)
- [ ] Asked clarifying questions (3 pts)
- [ ] Helped peers troubleshoot (2 pts)

---

## Instructor Notes

### Before the Workshop

- [ ] Set up a practice GitHub repository for participants
- [ ] Pre-create branches with intentional conflicts
- [ ] Have solution branches ready for quick reference
- [ ] Test all labs on your machine

### During the Workshop

- **Lab 1:** Assign pair partners for code review (good peer learning)
- **Lab 2:** Show interactive rebase live; many learn better by watching first
- **Lab 3:** Circulate during challenges; this is high-anxiety material
  - Normalize mistakes
  - Celebrate recovery
  - Use successful solvers as peer teachers

### Common Issues

- **Slow internet:** Pre-download Docker images if needed
- **Authentication:** Have SSH key setup documented
- **Confusion:** Labs 2 & 3 build complex mental models; allow extra time
- **Frustration:** Emphasize that Git is tool, not adversary; everyone makes mistakes

### Timing Flexibility

- Lab 1 is core—don't skip
- Lab 2 can extend into break or be homework
- Lab 3 may need time extension for slower learners—prioritize understanding over speed

### Success Metrics

- Participants can push/pull without panic
- Participants can resolve a merge conflict independently
- Participants trust `git reflog` to recover
- Participants understand GitHub Flow workflow
- Participants write clear commit messages
