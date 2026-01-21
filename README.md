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

This workshop is organized into 8 modules, following a progressive learning path:

### [Module 00: Setup](./00-setup/)
Get your development environment ready and familiarize yourself with workshop tools.
- Environment setup
- Tool installation
- Account creation
- Workshop orientation

### [Module 01: DevOps Foundations](./01-devops-foundations/)
Learn the core principles, culture, and practices that define DevOps.
- DevOps philosophy and culture
- CI/CD overview
- Infrastructure as Code concepts
- Collaboration practices

### [Module 02: Git, GitHub & Pull Requests](./02-git-github-prs/)
Master version control and collaborative development workflows.
- Git fundamentals
- Branching strategies
- Pull request workflow
- Code review best practices

📖 **Cheatsheet**: [Git Commands](./cheatsheets/git-commands.md)

### [Module 03: Docker & Container Registry](./03-docker-registry/)
Learn containerization and container management.
- Docker fundamentals
- Writing optimized Dockerfiles
- Container registry operations
- Image management

📖 **Resources**:
- [Docker Commands Cheatsheet](./cheatsheets/docker-commands.md)
- [Dockerfile Starter Template](./templates/dockerfile-starter)

### [Module 04: Continuous Integration with GitHub Actions](./04-ci-github-actions/)
Build automated CI pipelines using GitHub Actions.
- GitHub Actions fundamentals
- Workflow syntax and triggers
- Build automation
- Testing automation

📖 **Template**: [GitHub Actions Workflow Starter](./templates/workflow-starter.yml)

### [Module 05: Continuous Delivery with Jenkins & Portainer](./05-cd-jenkins-portainer/)
Implement continuous delivery and deployment automation.
- Jenkins pipeline creation
- Deployment automation
- Container orchestration with Portainer
- Environment promotion

📖 **Template**: [Jenkinsfile Starter](./templates/Jenkinsfile-starter)

### [Module 06: Monitoring & On-Call](./06-monitoring-oncall/)
Set up monitoring, alerting, and incident response practices.
- Monitoring fundamentals
- Alerting best practices
- Incident response
- Postmortem culture

📖 **Resources**:
- [On-Call First 10 Minutes](./cheatsheets/oncall-first-10-minutes.md)
- [Runbook Template](./templates/runbook-template.md)
- [Postmortem Template](./templates/postmortem-template.md)

### [Module 07: Capstone Project](./07-capstone/)
Apply everything you've learned in a comprehensive end-to-end project.
- Complete CI/CD pipeline
- Containerized application
- Deployment automation
- Monitoring and documentation

📖 **Template**: [Presentation Template](./templates/presentation-template.md)

## 🛠️ Repository Structure

```
DEVOPS-WORKSHOP/
├── 00-setup/                    # Module 0: Setup and prerequisites
├── 01-devops-foundations/       # Module 1: DevOps principles
├── 02-git-github-prs/          # Module 2: Version control
├── 03-docker-registry/         # Module 3: Containerization
├── 04-ci-github-actions/       # Module 4: Continuous Integration
├── 05-cd-jenkins-portainer/    # Module 5: Continuous Delivery
├── 06-monitoring-oncall/       # Module 6: Monitoring & incidents
├── 07-capstone/                # Module 7: Final project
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
│   └── oncall-first-10-minutes.md # On-call quick guide
└── .github/                    # GitHub configuration
    ├── PULL_REQUEST_TEMPLATE.md
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.yml
    │   ├── improvement.yml
    │   ├── runbook.yml
    │   └── ...
    └── CODEOWNERS
```

## 📖 How to Use This Repository

### For Learners

1. **Sequential Learning**: Progress through modules 00-07 in order
2. **Hands-on Practice**: Each module contains practical exercises
3. **Use Templates**: Leverage the starter templates for your projects
4. **Reference Cheatsheets**: Keep cheatsheets handy while working
5. **Submit PRs**: Practice the workflow by submitting pull requests
6. **Complete Capstone**: Apply all concepts in the final project

### For Instructors

1. **Module Structure**: Each module has its own README with learning objectives
2. **Customization**: Adapt module content to your audience needs
3. **Templates**: Provide templates to students to reduce friction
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

### Quick Start

1. **Fork this repository** (if external contributor)
   ```bash
   # Or clone directly if you have access
   git clone https://github.com/Uganda-Christian-University/DEVOPS-WORKSHOP.git
   cd DEVOPS-WORKSHOP
   ```

2. **Start with Module 00**
   ```bash
   cd 00-setup
   # Follow the README instructions
   ```

3. **Use templates as you progress**
   ```bash
   # Copy templates to your working directory
   cp templates/dockerfile-starter my-app/Dockerfile
   ```

4. **Submit pull requests for review**
   - Create a feature branch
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

Track your progress through the workshop:

- [ ] Module 00: Setup completed
- [ ] Module 01: DevOps Foundations completed
- [ ] Module 02: Git & GitHub completed
- [ ] Module 03: Docker completed
- [ ] Module 04: GitHub Actions completed
- [ ] Module 05: Jenkins & Portainer completed
- [ ] Module 06: Monitoring & On-Call completed
- [ ] Module 07: Capstone completed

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

- [Setup Guide](./00-setup/)
- [Git Cheatsheet](./cheatsheets/git-commands.md)
- [Docker Cheatsheet](./cheatsheets/docker-commands.md)
- [On-Call Guide](./cheatsheets/oncall-first-10-minutes.md)
- [Templates Directory](./templates/)
- [Issue Templates](./.github/ISSUE_TEMPLATE/)
- [PR Template](./.github/PULL_REQUEST_TEMPLATE.md)

---

**Ready to start?** Head to [Module 00: Setup](./00-setup/) to begin your DevOps journey! 🚀
