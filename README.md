# DevOps Workshop

Welcome to the DevOps Workshop repository! This is a comprehensive, hands-on workshop designed to take you from DevOps fundamentals to production-ready practices. This repository serves both as a learning platform and a living operational reference guide.

## 🎯 Workshop Objectives

By the end of this workshop, you will:
- Understand core DevOps principles and culture
- Master Git, GitHub, and collaborative workflows
- Build and deploy containerized applications
- Implement CI/CD pipelines
- Establish monitoring and on-call practices
- Complete an end-to-end capstone project

## 📚 Course Structure

This workshop is organized into 8 modules, following a progressive learning path. **Each module is in its own Git branch** to provide an isolated learning environment.

### Module 00: Setup (Branch: `00-setup`)
Get your development environment ready and familiarize yourself with workshop tools.
- Environment setup
- Tool installation
- Account creation
- Workshop orientation

**Switch to module**: `git checkout 00-setup`

### Module 01: DevOps Foundations (Branch: `01-devops-foundations`)
Learn the core principles, culture, and practices that define DevOps.
- DevOps philosophy and culture
- CI/CD overview
- Infrastructure as Code concepts
- Collaboration practices

**Switch to module**: `git checkout 01-devops-foundations`

### Module 02: Git, GitHub & Pull Requests (Branch: `02-git-github-prs`)
Master version control and collaborative development workflows.
- Git fundamentals
- Branching strategies
- Pull request workflow
- Code review best practices

📖 **Cheatsheet**: [Git Commands](./cheatsheets/git-commands.md)

**Switch to module**: `git checkout 02-git-github-prs`

### Module 03: Docker & Container Registry (Branch: `03-docker-registry`)
Learn containerization and container management.
- Docker fundamentals
- Writing optimized Dockerfiles
- Container registry operations
- Image management

📖 **Resources**:
- [Docker Commands Cheatsheet](./cheatsheets/docker-commands.md)
- [Dockerfile Starter Template](./templates/dockerfile-starter)

**Switch to module**: `git checkout 03-docker-registry`

### Module 04: Continuous Integration with GitHub Actions (Branch: `04-ci-github-actions`)
Build automated CI pipelines using GitHub Actions.
- GitHub Actions fundamentals
- Workflow syntax and triggers
- Build automation
- Testing automation

📖 **Template**: [GitHub Actions Workflow Starter](./templates/workflow-starter.yml)

**Switch to module**: `git checkout 04-ci-github-actions`

### Module 05: Continuous Delivery with Jenkins & Portainer (Branch: `05-cd-jenkins-portainer`)
Implement continuous delivery and deployment automation.
- Jenkins pipeline creation
- Deployment automation
- Container orchestration with Portainer
- Environment promotion

📖 **Template**: [Jenkinsfile Starter](./templates/Jenkinsfile-starter)

**Switch to module**: `git checkout 05-cd-jenkins-portainer`

### Module 06: Monitoring & On-Call (Branch: `06-monitoring-oncall`)
Set up monitoring, alerting, and incident response practices.
- Monitoring fundamentals
- Alerting best practices
- Incident response
- Postmortem culture

📖 **Resources**:
- [On-Call First 10 Minutes](./cheatsheets/oncall-first-10-minutes.md)
- [Runbook Template](./templates/runbook-template.md)
- [Postmortem Template](./templates/postmortem-template.md)

**Switch to module**: `git checkout 06-monitoring-oncall`

### Module 07: Capstone Project (Branch: `07-capstone`)
Apply everything you've learned in a comprehensive end-to-end project.
- Complete CI/CD pipeline
- Containerized application
- Deployment automation
- Monitoring and documentation

📖 **Template**: [Presentation Template](./templates/presentation-template.md)

**Switch to module**: `git checkout 07-capstone`

## 🛠️ Repository Structure

### Main Branch
The main branch contains shared resources accessible from all modules:

```
DEVOPS-WORKSHOP/ (main branch)
├── simple-api/                 # Training application for all exercises
│   ├── index.js                # Simple REST API (~100 lines)
│   ├── Dockerfile              # Container definition
│   └── tests/                  # Test files for CI
├── lab-solutions/              # Solutions for each module (pacing support)
│   ├── 02-git-github-prs/
│   ├── 03-docker-registry/
│   ├── 04-ci-github-actions/
│   ├── 05-cd-jenkins-portainer/
│   ├── 06-monitoring-oncall/
│   └── 07-capstone/
├── templates/                  # Reusable templates
│   ├── dockerfile-starter      # Docker template
│   ├── workflow-starter.yml    # GitHub Actions template
│   ├── Jenkinsfile-starter     # Jenkins pipeline template
│   ├── runbook-template.md     # Operational runbook template
│   ├── postmortem-template.md  # Incident postmortem template
│   └── presentation-template.md # Project presentation template
├── cheatsheets/                # Quick reference guides
│   ├── git-commands.md         # Git command reference
│   ├── docker-commands.md      # Docker command reference
│   ├── oncall-first-10-minutes.md # On-call quick guide
│   ├── bad-pr-examples.md      # Day 2: What NOT to do in PRs
│   └── chaos-injection-scenarios.md # Day 5: Incident simulation
└── .github/                    # GitHub configuration
    ├── PULL_REQUEST_TEMPLATE.md
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.yml
    │   ├── improvement.yml
    │   ├── runbook.yml
    │   └── ...
    └── CODEOWNERS
```

### Module Branches
Each module has its own dedicated branch:
- `00-setup` - Module 0: Setup and prerequisites
- `01-devops-foundations` - Module 1: DevOps principles
- `02-git-github-prs` - Module 2: Version control
- `03-docker-registry` - Module 3: Containerization
- `04-ci-github-actions` - Module 4: Continuous Integration
- `05-cd-jenkins-portainer` - Module 5: Continuous Delivery
- `06-monitoring-oncall` - Module 6: Monitoring & incidents
- `07-capstone` - Module 7: Final project

## 📖 How to Use This Repository

### For Learners

1. **Sequential Learning**: Progress through module branches 00-07 in order
2. **Branch Navigation**: Switch between module branches using `git checkout <branch-name>`
3. **Hands-on Practice**: Each module branch contains practical exercises
4. **Use Templates**: Access templates from the main branch or any module branch
5. **Reference Cheatsheets**: Keep cheatsheets handy while working
6. **Submit PRs**: Practice the workflow by submitting pull requests
7. **Complete Capstone**: Apply all concepts in the final project (branch `07-capstone`)

### For Instructors

1. **Module Branches**: Each module has its own branch with learning objectives
2. **Customization**: Adapt module content on each branch to your audience needs
3. **Templates**: Provide templates to students to reduce friction (available on main branch)
4. **Assessment**: Use the capstone project for comprehensive evaluation
5. **Issue Templates**: Use GitHub issues for assignments and discussions

### For Operations Teams

This repository serves as an operational reference:

- **Runbooks**: Use templates to document operational procedures
- **Postmortems**: Document incidents using the postmortem template
- **Cheatsheets**: Quick reference for on-call and daily operations
- **Templates**: Standardize CI/CD configurations across teams

## 🚀 Getting Started

### Prerequisites

Before starting the workshop, ensure you have:
- [ ] GitHub account
- [ ] Git installed locally
- [ ] Docker installed locally
- [ ] A code editor (VS Code recommended)
- [ ] Basic command-line knowledge

### Repository Maintainers: Initial Setup

**Important**: After merging this PR, run the setup script to create module branches:

```bash
# Run the automated setup script
./setup-module-branches.sh
```

This will create all 8 module branches. See [SETUP_INSTRUCTIONS.md](./SETUP_INSTRUCTIONS.md) for detailed setup information.

### Quick Start

1. **Clone this repository**
   ```bash
   git clone https://github.com/Uganda-Christian-University/DEVOPS-WORKSHOP.git
   cd DEVOPS-WORKSHOP
   ```

2. **View available module branches**
   ```bash
   git branch -r | grep -E '(00|01|02|03|04|05|06|07)-'
   ```

3. **Start with Module 00**
   ```bash
   git checkout 00-setup
   # Follow the README instructions in this branch
   ```

4. **Access templates from any branch**
   ```bash
   # Templates are available on all branches
   cp templates/dockerfile-starter my-app/Dockerfile
   ```

5. **Move to the next module**
   ```bash
   git checkout 01-devops-foundations
   # Continue your learning journey
   ```

6. **Submit pull requests for review**
   - Create a feature branch from the module branch you're working on
   - Make your changes
   - Submit PR using the PR template
   - Address review feedback

## 📝 Contributing

We welcome contributions! Here's how to contribute:

### Workflow

1. **Create a branch** following our naming convention:
   ```bash
   git checkout -b feature/module-XX-description
   ```

2. **Make your changes** following the existing patterns

3. **Submit a Pull Request** using the [PR template](.github/PULL_REQUEST_TEMPLATE.md)

4. **Address feedback** from reviewers

### Branch Naming Convention

- `feature/` - New content or features
- `bugfix/` - Corrections and fixes
- `docs/` - Documentation updates
- `chore/` - Maintenance tasks

### Code Owners

Changes to certain areas require approval from specific teams. See [CODEOWNERS](.github/CODEOWNERS) for details.

## 📋 Issue Templates

We provide several issue templates for different purposes:

- **Bug Report**: Report errors or problems
- **Improvement**: Suggest enhancements
- **Runbook Request**: Request operational documentation
- **Epic/Module**: Plan new modules or major features

## 🎓 Learning Resources

### Simple API (Training Application)
A deliberately simple REST API for hands-on exercises:
- **Location**: [`/simple-api`](./simple-api/)
- **What it does**: Task management with 4 endpoints
- **Why it exists**: Understandable by non-devs, real enough for meaningful exercises
- **Used in**: Modules 03-07 (Docker, CI, CD, Monitoring, Capstone)

### Lab Solutions
If you get stuck, solutions are available. **This is not cheating—it's pacing management.**
- **Location**: [`/lab-solutions`](./lab-solutions/)
- Try for 5-10 minutes first, then check solutions to keep pace with the group.

### Templates
All templates are located in the [`/templates`](./templates/) directory:
- Docker: [`dockerfile-starter`](./templates/dockerfile-starter)
- GitHub Actions: [`workflow-starter.yml`](./templates/workflow-starter.yml)
- Jenkins: [`Jenkinsfile-starter`](./templates/Jenkinsfile-starter)
- Runbook: [`runbook-template.md`](./templates/runbook-template.md)
- Postmortem: [`postmortem-template.md`](./templates/postmortem-template.md)
- Presentation: [`presentation-template.md`](./templates/presentation-template.md)

### Cheatsheets
Quick reference guides in the [`/cheatsheets`](./cheatsheets/) directory:
- [Git Commands](./cheatsheets/git-commands.md)
- [Docker Commands](./cheatsheets/docker-commands.md)
- [On-Call First 10 Minutes](./cheatsheets/oncall-first-10-minutes.md)
- [Bad PR Examples](./cheatsheets/bad-pr-examples.md) - Day 2 teaching material
- [Chaos Injection Scenarios](./cheatsheets/chaos-injection-scenarios.md) - Day 5 capstone escalation

## 🤝 Support

### Getting Help

- **Module Questions**: Open an issue using the appropriate template
- **Technical Issues**: Check the troubleshooting sections in each module
- **Discussion**: Use GitHub Discussions for general questions
- **Office Hours**: [Schedule and location TBD]

### Communication Channels

- **GitHub Issues**: Technical questions and module feedback
- **Pull Requests**: Code reviews and content contributions
- **[Team Channel]**: Real-time discussions (Slack/Teams)

## 📊 Progress Tracking

Track your progress through the workshop by checking out each module branch:

- [ ] Module 00: Setup completed (`git checkout 00-setup`)
- [ ] Module 01: DevOps Foundations completed (`git checkout 01-devops-foundations`)
- [ ] Module 02: Git & GitHub completed (`git checkout 02-git-github-prs`)
- [ ] Module 03: Docker completed (`git checkout 03-docker-registry`)
- [ ] Module 04: GitHub Actions completed (`git checkout 04-ci-github-actions`)
- [ ] Module 05: Jenkins & Portainer completed (`git checkout 05-cd-jenkins-portainer`)
- [ ] Module 06: Monitoring & On-Call completed (`git checkout 06-monitoring-oncall`)
- [ ] Module 07: Capstone completed (`git checkout 07-capstone`)

## 🏆 Certificate

Upon successful completion of all modules and the capstone project, participants will receive a certificate of completion.

## 📅 Workshop Schedule

[Add your workshop schedule here if applicable]

## 📄 License

[Specify your license here]

## 🙏 Acknowledgments

This workshop was developed by the DevOps team at Uganda Christian University.

Special thanks to all contributors who have helped improve this workshop.

---

## Quick Links

### Main Branch Resources
- [Simple API](./simple-api/) - Training application for all exercises
- [Lab Solutions](./lab-solutions/) - Catch up if stuck (not cheating!)
- [Git Cheatsheet](./cheatsheets/git-commands.md)
- [Docker Cheatsheet](./cheatsheets/docker-commands.md)
- [On-Call Guide](./cheatsheets/oncall-first-10-minutes.md)
- [Bad PR Examples](./cheatsheets/bad-pr-examples.md) - Day 2 teaching
- [Chaos Scenarios](./cheatsheets/chaos-injection-scenarios.md) - Day 5 capstone
- [Templates Directory](./templates/)
- [Issue Templates](./.github/ISSUE_TEMPLATE/)
- [PR Template](./.github/PULL_REQUEST_TEMPLATE.md)

### Module Branches
Switch to any module branch to access its content:
- `git checkout 00-setup` - Setup Guide
- `git checkout 01-devops-foundations` - DevOps Foundations
- `git checkout 02-git-github-prs` - Git & GitHub
- `git checkout 03-docker-registry` - Docker & Registry
- `git checkout 04-ci-github-actions` - GitHub Actions CI
- `git checkout 05-cd-jenkins-portainer` - Jenkins & Portainer CD
- `git checkout 06-monitoring-oncall` - Monitoring & On-Call
- `git checkout 07-capstone` - Capstone Project

---

**Ready to start?** Switch to the first module with `git checkout 00-setup` to begin your DevOps journey! 🚀
