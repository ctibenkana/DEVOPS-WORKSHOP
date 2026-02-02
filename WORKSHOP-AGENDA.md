# DevOps Workshop - Educational Agenda

## Uganda Christian University

---

## Workshop Overview

**Duration:** 5 Days

**Schedule:** Days 1-4 (9:00 AM - 1:30 PM) | Day 5 (9:00 AM - 5:00 PM)

**Target Audience:** Mixed experience levels (Beginners to Intermediate)**Workshop Goals:**

- Master Git workflows and collaboration
- Understand containerization with Docker
- Build and deploy CI/CD pipelines with Jenkins
- Troubleshoot deployment issues effectively
- Establish DevOps best practices and culture

---

## 📅 Day 1: DevOps Foundations & Git Mastery

**Time:** 9:00 AM - 1:30 PM

### Session 1 (9:00 AM - 10:30 AM)

#### 1. Introduction to DevOps (9:00 - 10:30)

**Learning Objectives:**

- Understand what DevOps is and why it matters
- Learn the DevOps lifecycle and culture
- Identify common deployment frustrations and solutions

**Topics:**

- Traditional software development vs DevOps
- The DevOps infinity loop: Plan → Code → Build → Test → Release → Deploy → Operate → Monitor
- DevOps culture: Collaboration, communication, and automation
- Real-world case studies: Deployment failures and how DevOps prevents them

**Activity:** Group discussion on current deployment challenges

**Break (10:30 - 10:45)**

### Session 2 (10:45 AM - 12:15 PM)

#### 2. Git Advanced Concepts (10:45 - 12:15)

**Learning Objectives:**

- Understand when to use different Git strategies
- Learn advanced Git operations

**Topics:**

- Git fundamentals review (for mixed skill levels)
  - creating branches.
  - commint code/ commit messages.
  - cloning/initialisation of a folder.
  - Creating repos.
- **Pull requests and code reviews:**
  - Creating effective pull requests
  - Reviewing code professionally
  - Using PR templates
- **Advanced operations:**
  - Merge vs Rebase: When to use which
  - Rebasing: Interactive rebase to clean history
  - Cherry-picking: Moving specific commits between branches
  - Git stash: Saving work temporarily

**Hands-on Lab:**

- Implement a GitHub Flow workflow
- Create and review pull requests
- Practice interactive rebase to squash commits
- Cherry-pick a bugfix from main to release branch

**Break (12:15 - 12:30)**

### Session 3 (12:30 PM - 1:30 PM)

#### 3. Git Error Handling & Troubleshooting (12:30 - 1:30)

**Learning Objectives:**

- Diagnose and fix common Git errors
- Recover from mistakes confidently
- Handle push/pull issues independently

**Topics:**

- **Common Git errors when pushing:**
  - "Updates were rejected" - understanding push failures
  - "Non-fast-forward updates" - why Git rejects your push
  - "Remote contains work that you do not have" - how to sync
  - Force push dangers and when it's safe
- **Common Git errors when pulling:**
  - "Your branch is behind" - what it means and how to fix
  - "Merge conflicts" - step-by-step resolution with conflict markers
  - "Already up to date" but changes aren't showing - branch confusion
  - Pulling into uncommitted changes
- **Recovery and undo operations:**
  - `git reset` (soft, mixed, hard) - when to use each
  - `git revert` - safely undo commits
  - `git reflog` - recover "lost" commits
  - Detached HEAD state - what happened and how to recover
  - Accidentally committed to the wrong branch - how to move commits
  - Committed sensitive data - immediate cleanup steps

**Hands-on Lab (Troubleshooting Challenge):**

- Work through 10 intentionally broken Git scenarios:
  1. Fix a rejected push
  2. Resolve a merge conflict with conflict markers
  3. Recover from wrong branch commit
  4. Fix detached HEAD
  5. Undo the last 3 commits safely
  6. Pull when local and remote diverged
  7. Remove accidentally committed secret file
  8. Cherry-pick without bringing entire branch
  9. Rebase when you meant to merge
  10. Recover from accidental hard reset

---

## 📅 Day 2: Containerization with Docker

**Time:** 9:00 AM - 1:30 PM

### Session 1 (9:00 AM - 10:30 AM)

#### 1. Introduction to Containers (9:00 - 10:30)

**Learning Objectives:**

- Understand what containers are and why they're essential
- Learn the difference between containers and virtual machines
- Understand Docker architecture

**Topics:**

- The problem containers solve: "It works on my machine"
- Containers vs VMs: Resource usage, speed, portability
- Docker architecture: Client, daemon, registry
- Images vs Containers: The blueprint and the running instance
- Docker ecosystem overview

**Activity:** Visual comparison of traditional deployment vs containerized deployment

**Break (10:30 - 10:45)**

### Session 2 (10:45 AM - 12:15 PM)

#### 2. Docker Fundamentals & Building Images (10:45 - 12:15)

**Learning Objectives:**

- Install and configure Docker
- Run your first containers
- Create Dockerfiles and build images

**Topics:**

- Docker installation and setup
- Running containers: `docker run`, `docker ps`, `docker stop`
- Working with images: `docker pull`, `docker images`
- Container lifecycle management
- Dockerfile basics (FROM, RUN, COPY, CMD)
- Building and tagging images

**Hands-on Lab:**

- Install Docker Desktop/Engine
- Run pre-built containers (nginx, redis, postgres)
- Write your first Dockerfile
- Build and run a custom image

**Break (12:15 - 12:30)**

### Session 3 (12:30 PM - 1:30 PM)

#### 3. Docker Compose & Troubleshooting (12:30 - 1:30)

**Learning Objectives:**

- Orchestrate multiple containers
- Troubleshoot container issues
- Debug common problems

**Topics:**

- Docker Compose fundamentals
- Writing docker-compose.yml files
- Service definitions and networking
- Volumes and data persistence
- Common container errors and solutions
- `docker logs` and `docker exec` for debugging
- Port mapping and networking issues

**Hands-on Lab:**

- Create a multi-container application with Docker Compose (frontend, backend, database)
- Debug intentionally broken containers
- Fix networking and permission issues

---

## 📅 Day 3: Continuous Integration with Jenkins

**Time:** 9:00 AM - 1:30 PM

### Session 1 (9:00 AM - 10:30 AM)

#### 1. Introduction to CI/CD (9:00 - 10:30)

**Learning Objectives:**

- Understand the CI/CD pipeline concept
- Learn the benefits of automation
- Identify integration challenges

**Topics:**

- What is Continuous Integration?
- What is Continuous Delivery vs Continuous Deployment?
- The cost of manual deployments
- CI/CD pipeline stages: Build → Test → Deploy
- Popular CI/CD tools comparison (Jenkins, GitHub Actions, GitLab CI)

**Activity:** Map your current deployment process vs ideal CI/CD pipeline

**Break (10:30 - 10:45)**

### Session 2 (10:45 AM - 12:15 PM)

#### 2. Jenkins Fundamentals & Setup (10:45 - 12:15)

**Learning Objectives:**

- Set up Jenkins
- Create your first pipeline

**Topics:**

- Installing Jenkins (Docker-based approach)
- Jenkins UI navigation/ User management and security
- Introduction to Jenkinsfile

**Hands-on Lab:**

- Deploy Jenkins using Docker Compose
- Complete initial setup
- Install essential plugins
- Create a simple Jenkinsfile

**Break (12:15 - 12:30)**

### Session 3 (12:30 PM - 1:30 PM)

#### 3. Building Jenkins Pipelines (12:30 - 1:30)

**Learning Objectives:**

- Write Jenkinsfile pipelines
- Build Docker images in Jenkins
- Integrate automated testing

**Topics:**

- Pipeline as Code concept
- Jenkinsfile structure (declarative syntax)
- Stages, steps, and agents
- Environment variables and credentials

**Hands-on Lab:**

- Create a complete pipeline that:
  - Checks out code from Git
  - Builds a Docker image
  - Runs automated tests
  - Pushes to local registry
  - Handles failures gracefully

---

## 📅 Day 4: Continuous Deployment & Container Orchestration

**Time:** 9:00 AM - 1:30 PM

### Session 1 (9:00 AM - 10:30 AM)

#### 1. Introduction to Portainer & Deployment (9:00 - 10:30)

**Learning Objectives:**

- Understand container management
- Set up Portainer
- Deploy applications visually

**Topics:**

- Challenges of managing multiple containers
- Introduction to Portainer as a management UI
- Portainer installation and setup
- Deployment strategies: Blue-Green, Rolling updates
- Health checks and container monitoring

**Hands-on Lab:**

- Deploy Portainer using Docker
- Explore the dashboard
- Deploy a multi-container application
- View logs and container stats

**Break (10:30 - 10:45)**

### Session 2 (10:45 AM - 12:15 PM)

#### 2. Automated Deployment with Jenkins & Portainer (10:45 - 12:15)

**Learning Objectives:**

- Automate deployments from Jenkins
- Deploy to containers using pipelines
- Implement rollback strategies

**Topics:**

- Jenkins-to-Docker integration
- Deploying containers from pipelines
- SSH-based deployments
- Secrets management basics
- Rollback procedures
- Pipeline triggering strategies (webhooks)

**Hands-on Lab:**

- Create an end-to-end pipeline:
  - Build application
  - Run tests
  - Build Docker image
  - Deploy to server
  - Verify deployment health
- Set up GitHub webhooks for automatic builds

**Break (12:15 - 12:30)**

### Session 3 (12:30 PM - 1:30 PM)

#### 3. Security & Multi-Environment Deployment (12:30 - 1:30)

**Learning Objectives:**

- Secure your CI/CD pipeline
- Manage secrets safely
- Handle different environments

**Topics:**

- Credentials management in Jenkins
- Environment variables and secrets
- Environment-specific configurations (dev, staging, prod)
- Parameterized builds
- Basic security best practices

**Hands-on Lab:**

- Configure Jenkins credentials securely
- Create parameterized pipeline for multiple environments
- Deploy to dev and staging environments
- Implement basic security measures

---

## 📅 Day 5: Troubleshooting & Best Practices

**Time:** 9:00 AM - 5:00 PM (Full Day)

### Morning Session (9:00 AM - 12:00 PM)

#### 1. Systematic Troubleshooting (9:00 - 10:30)

**Learning Objectives:**

- Develop systematic debugging approaches
- Read and interpret logs effectively
- Solve real-world deployment problems

**Topics:**

- Systematic troubleshooting methodology
- Reading container logs: `docker logs`, Portainer logs
- Common deployment issues and solutions:
  - Container won't start (exit codes, startup errors)
  - Network connectivity issues (port conflicts, DNS)
  - Resource constraints (CPU, memory limits)
  - Permission problems (file access, user permissions)
  - Configuration errors (environment variables, missing files)
- Debugging tools and techniques
- Reading and interpreting error messages
- When to restart vs when to investigate

**Hands-on Lab:**

- Fix 5 broken deployments with different issues
- Practice reading and analyzing logs
- Debug networking problems
- Resolve resource and permission issues

**Break (10:30 - 10:45)**

#### 2. Pipeline Debugging & Build Failures (10:45 - 12:00)

**Learning Objectives:**

- Troubleshoot Jenkins pipeline failures
- Debug Docker build issues
- Handle test failures in CI/CD

**Topics:**

- Common Jenkins pipeline errors:
  - Build fails but works locally
  - Docker build failures in pipeline
  - Test failures in CI environment
  - Permission denied errors
  - Plugin conflicts
- Reading Jenkins console output
- Debugging Dockerfile build issues
- Handling flaky tests
- Environment variable problems

**Hands-on Lab:**

- Debug failing pipelines
- Fix Docker build errors
- Resolve environment-specific issues
- Handle test failures

---

### Afternoon Session (1:00 PM - 5:00 PM)

#### 3. DevOps Best Practices & Communication (1:00 - 2:30)

**Learning Objectives:**

- Establish team workflows
- Improve deployment communication
- Implement continuous improvement

**Topics:**

- **Communication protocols for deployments:**
  - Pre-deployment notifications (addressing participant concerns)
  - Change management procedures
  - Incident response protocols
  - Proper handoff documentation
- **Documentation best practices:**
  - README files for projects
  - Deployment runbooks
  - Troubleshooting guides
- **Testing strategies:**
  - Allocating adequate time for testing
  - Test environments
  - Automated vs manual testing
- **Code review culture:**
  - Constructive feedback
  - Review checklists
- **Continuous improvement:**
  - Learning from failures (blameless postmortems)
  - Feedback loops
  - Iterative improvements

**Activity:** Create a deployment communication plan for your team

**Break (2:30 - 2:45)**

#### 4. Real-World Scenarios & Practice (2:45 - 4:00)

**Learning Objectives:**

- Apply all workshop knowledge
- Work through complex scenarios
- Build confidence for real deployments

**Scenarios:**

1. **Emergency Hotfix:** Deploy urgent bug fix through pipeline
2. **Feature Rollback:** Something broke in production, roll back
3. **Multi-service Update:** Update app with database migration
4. **New Team Member:** Set up development environment for someone new
5. **Performance Issue:** App is slow, debug and fix

**Team Activity:**

- Small groups work through different scenarios
- Present solutions and approaches
- Discuss alternative strategies

#### 5. Workshop Review & Next Steps (4:00 - 5:00)

**Final Review:**

- Key concepts recap:
  - Git workflows and collaboration
  - Docker containerization
  - Jenkins CI/CD pipelines
  - Portainer deployment
  - Troubleshooting approaches
- Common pitfalls and how to avoid them
- Resources for continued learning

**Q&A Session:**

- Open discussion
- Clarify any remaining questions
- Share experiences from the week

**Next Steps:**

- Recommended practice projects
- Community resources and forums
- Further learning paths
- Certificate distribution

**Closing:**

- Workshop feedback
- Final thoughts and encouragement

---

## 📚 Additional Resources

### Pre-Workshop Preparation

- Install Git: https://git-scm.com/downloads
- Install Docker Desktop: https://www.docker.com/products/docker-desktop
- Create accounts:
  - GitHub: https://github.com
  - Docker Hub: https://hub.docker.com

### Recommended Reading

- "The Phoenix Project" by Gene Kim
- "The DevOps Handbook" by Gene Kim et al.
- "Continuous Delivery" by Jez Humble

### Online Resources

- Docker Documentation: https://docs.docker.com
- Jenkins Documentation: https://www.jenkins.io/doc
- Git Pro Book: https://git-scm.com/book

### Practice Platforms

- Katacoda (interactive labs)
- Play with Docker
- GitHub Learning Lab

---

## 🎯 Learning Outcomes

By the end of this workshop, participants will be able to:

1. ✅ Implement professional Git workflows for team collaboration
2. ✅ Containerize applications using Docker
3. ✅ Build and maintain CI/CD pipelines with Jenkins
4. ✅ Deploy applications using Portainer
5. ✅ Troubleshoot common deployment issues systematically
6. ✅ Debug container and pipeline failures independently
7. ✅ Read and interpret logs effectively
8. ✅ Apply DevOps best practices to team workflows
9. ✅ Communicate effectively about deployments and changes
10. ✅ Handle real-world deployment scenarios confidently

---

## 📝 Daily Schedule Template

### Days 1-4 (9:00 AM - 1:30 PM)

**9:00 - 10:30** - Session 1
**10:30 - 10:45** - Breakfast
**10:45 - 12:15** - Session 2
**12:15 - 12:30** - Short break
**12:30 - 1:30** - Session 3 (hands-on practice & Q&A)

### Day 5 (9:00 AM - 5:00 PM) - Full Day

**9:00 - 10:30** - Morning session part 1
**10:30 - 10:45** - Breakfast
**10:45 - 12:00** - Morning session part 2
**12:00 - 1:00** - Lunch break
**1:00 - 2:30** - Afternoon session part 1
**2:30 - 2:45** - Afternoon break
**2:45 - 4:00** - Afternoon session part 2
**4:00 - 5:00** - Workshop wrap-up and Q&A

---
