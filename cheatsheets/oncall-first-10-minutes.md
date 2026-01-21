# On-Call: First 10 Minutes Checklist

## When You Get Paged

### 0-2 Minutes: Acknowledge and Assess

#### Step 1: Acknowledge the Alert (30 seconds)
- [ ] Acknowledge the alert in your monitoring system
- [ ] Note the time you were paged
- [ ] Identify the alert severity level

#### Step 2: Initial Assessment (90 seconds)
- [ ] Read the alert message carefully
- [ ] Check which service/system is affected
- [ ] Review the alert details (metrics, logs, traces)
- [ ] Determine if this is a known issue (check recent incidents)

**Quick Questions to Answer:**
- What is alerting?
- What is the severity?
- Is this a customer-facing issue?
- Is there an obvious pattern or known cause?

---

### 2-5 Minutes: Communication and Context

#### Step 3: Communicate (60 seconds)
- [ ] Post in the incident channel (Slack, Teams, etc.)
  ```
  🚨 Alert received: [Alert Name]
  Service: [Service Name]
  Severity: [SEV-X]
  Status: Investigating
  ```
- [ ] Update the status page if customer-facing
- [ ] Ping your backup if needed

#### Step 4: Gather Context (2 minutes)
- [ ] Open relevant dashboards
- [ ] Check recent deployments/changes
  ```bash
  # Check recent deployments
  kubectl rollout history deployment/<name>
  # or check CI/CD pipeline
  ```
- [ ] Review recent commits
  ```bash
  git log --since="1 hour ago" --oneline
  ```
- [ ] Check system health metrics
- [ ] Look for correlated alerts

**Key Resources to Open:**
- Monitoring dashboard
- Log aggregation tool (e.g., Splunk, ELK)
- Recent deployment pipeline
- Service runbook
- Architecture diagram (if complex)

---

### 5-10 Minutes: Investigate and Triage

#### Step 5: Investigate (3 minutes)
- [ ] Check service health endpoints
  ```bash
  curl -i https://your-service.com/health
  ```
- [ ] Review error logs
  ```bash
  # Kubernetes
  kubectl logs -f <pod-name> --tail=100
  
  # Docker
  docker logs --tail=100 <container-id>
  ```
- [ ] Check resource utilization
  ```bash
  # CPU, memory, disk
  top
  df -h
  free -m
  ```
- [ ] Verify database connectivity
  ```bash
  # Test database connection
  mysql -h <host> -u <user> -p -e "SELECT 1"
  ```
- [ ] Check external dependencies

#### Step 6: Determine Impact (2 minutes)
- [ ] Identify affected users/services
- [ ] Estimate scope (percentage of requests/users)
- [ ] Classify severity accurately
- [ ] Check if issue is escalating or stable

**Severity Classification:**
- **SEV-1**: Total service outage, major security breach
- **SEV-2**: Significant degradation, partial outage
- **SEV-3**: Minor issues, isolated failures
- **SEV-4**: Minimal impact, informational

---

## Decision Point: What to Do Next?

### Scenario A: Quick Fix Available
**If you can resolve quickly (< 5 minutes):**
- [ ] Apply the fix
- [ ] Monitor for recovery
- [ ] Update incident channel
- [ ] Post-incident: schedule postmortem

### Scenario B: Need More Time/Help
**If investigation will take longer:**
- [ ] Update severity in incident channel
- [ ] Page additional team members if SEV-1 or SEV-2
- [ ] Establish incident commander if not you
- [ ] Set up a war room/call if needed
- [ ] Continue investigation with team

### Scenario C: Rollback Needed
**If caused by recent deployment:**
- [ ] Initiate rollback procedure
  ```bash
  # Kubernetes rollback
  kubectl rollout undo deployment/<name>
  
  # Or use your CD tool to rollback
  ```
- [ ] Monitor rollback progress
- [ ] Verify service recovery

### Scenario D: False Alarm
**If alert is spurious/resolved:**
- [ ] Document why alert triggered
- [ ] Update alert thresholds if needed
- [ ] Close incident
- [ ] Create ticket to fix alert

---

## Essential Commands Reference

### Quick Health Checks
```bash
# Service health
curl -I https://your-service.com/health

# Database connectivity
nc -zv db-host 5432

# Network connectivity
ping -c 3 external-service.com

# DNS resolution
nslookup your-service.com

# Check listening ports
netstat -tuln | grep LISTEN
ss -tuln | grep LISTEN
```

### Log Analysis
```bash
# Recent errors (Linux)
tail -n 100 /var/log/app.log | grep -i error

# Kubernetes logs
kubectl logs <pod-name> --tail=100
kubectl logs <pod-name> -c <container> --tail=100

# Docker logs
docker logs --tail=100 -f <container-id>

# System logs
journalctl -u <service-name> -n 100 --no-pager
```

### Resource Checks
```bash
# Disk usage
df -h

# Memory usage
free -m

# CPU usage
top -bn1 | head -20

# Kubernetes resource usage
kubectl top nodes
kubectl top pods

# Docker stats
docker stats --no-stream
```

### Service Status
```bash
# Systemd service
systemctl status <service-name>

# Kubernetes
kubectl get pods -n <namespace>
kubectl describe pod <pod-name>

# Docker
docker ps
docker inspect <container-id>
```

---

## Communication Templates

### Initial Alert Message
```
🚨 **INCIDENT ALERT**
Alert: [Alert Name]
Service: [Service Name]
Severity: [SEV-X]
Started: [Time]
Status: Investigating
Responder: @your-name

Initial observations:
- [What you see so far]

Dashboard: [link]
Runbook: [link]
```

### Status Update
```
📊 **STATUS UPDATE** - [Time]
Service: [Service Name]
Status: [Investigating/Identified/Resolved]

Findings:
- [What you've learned]

Impact:
- [Current user impact]

Next steps:
- [What you're doing next]

ETA: [If you have one]
```

### Resolution Message
```
✅ **INCIDENT RESOLVED**
Service: [Service Name]
Duration: [Start time] - [End time]
Root Cause: [Brief description]

Resolution:
- [What fixed it]

Impact:
- [Summary of impact]

Next Steps:
- [ ] Monitor for recurrence
- [ ] Schedule postmortem
- [ ] Update runbook

Postmortem: [Link when created]
```

---

## Escalation Guidelines

### When to Escalate
Escalate if any of these are true:
- [ ] Issue is SEV-1 (total outage)
- [ ] Issue is SEV-2 and persisting > 15 minutes
- [ ] You need subject matter expertise
- [ ] Multiple services affected
- [ ] Data loss or security concern
- [ ] Customer escalation

### Who to Escalate To
1. **Team Lead** - General escalation
2. **Service Owner** - Service-specific issues
3. **Database Team** - Database issues
4. **Security Team** - Security incidents
5. **Management** - Customer escalations, major outages

---

## Things to Avoid

### Don't:
- ❌ Make changes without understanding impact
- ❌ Assume without verifying
- ❌ Skip communication
- ❌ Make multiple changes at once
- ❌ Forget to document
- ❌ Panic or rush
- ❌ Ignore runbooks

### Do:
- ✅ Follow runbooks when available
- ✅ Communicate frequently
- ✅ Make one change at a time
- ✅ Document everything
- ✅ Ask for help early
- ✅ Think before acting
- ✅ Keep calm and systematic

---

## After the First 10 Minutes

### Continuing Investigation
- [ ] Set up monitoring dashboards
- [ ] Establish regular update cadence (every 15-30 min)
- [ ] Document findings as you go
- [ ] Keep detailed timeline
- [ ] Take screenshots/logs for postmortem

### Extended Incident Management
- [ ] Rotate responders if needed
- [ ] Keep stakeholders informed
- [ ] Update status page regularly
- [ ] Prepare for postmortem
- [ ] Track action items

---

## Mental Health & Self-Care

### During Incident
- Take deep breaths
- Stay hydrated
- Ask for help when overwhelmed
- Take breaks if incident is long

### After Incident
- Decompress with team
- Document while fresh
- Don't blame yourself
- Learn from it
- Rest and recover

---

## Quick Links Checklist

Keep these bookmarked:
- [ ] Monitoring dashboard
- [ ] Log aggregation tool
- [ ] Incident management tool
- [ ] Status page
- [ ] Runbooks repository
- [ ] Architecture diagrams
- [ ] Team contact list
- [ ] Escalation policy
- [ ] Postmortem template

---

## Remember

> "The first 10 minutes set the tone for the entire incident response. Stay calm, communicate clearly, and follow your training."

**Key Priorities:**
1. **Acknowledge** - Let everyone know you're on it
2. **Assess** - Understand what's happening
3. **Communicate** - Keep everyone informed
4. **Investigate** - Gather data systematically
5. **Act** - Take measured, deliberate action

---

## Resources
- Runbook templates: `/templates/runbook-template.md`
- Postmortem template: `/templates/postmortem-template.md`
- Team contact list: [Internal wiki]
- Escalation policy: [Internal wiki]
