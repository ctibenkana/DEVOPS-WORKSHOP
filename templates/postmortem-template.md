# Postmortem Template

## Incident Summary
- **Date of Incident**: [YYYY-MM-DD]
- **Duration**: [Start time] - [End time] ([total duration])
- **Severity**: [SEV-1/SEV-2/SEV-3/SEV-4]
- **Status**: [Resolved/Ongoing]
- **Incident Commander**: [Name]
- **Postmortem Author**: [Name]
- **Responders**: [List of people involved]

## Executive Summary
[2-3 sentences describing what happened, the impact, and the resolution]

## Impact
### User Impact
- **Users Affected**: [Number/percentage of users]
- **Services Affected**: [List of affected services]
- **Geographic Scope**: [Regions affected]
- **Functionality Impacted**: [What couldn't users do?]

### Business Impact
- **Revenue Impact**: [If applicable]
- **SLA Breach**: [Yes/No - if yes, details]
- **Reputation Impact**: [Customer complaints, social media mentions, etc.]

## Timeline
All times in [timezone]

| Time | Event |
|------|-------|
| HH:MM | [First indication of issue - alert fired, user report, etc.] |
| HH:MM | [Investigation began] |
| HH:MM | [Root cause identified] |
| HH:MM | [Fix applied] |
| HH:MM | [Service restored] |
| HH:MM | [Incident resolved] |

### Detailed Timeline
**[HH:MM]** - First Alert
- [Description of what triggered detection]
- [Initial symptoms observed]

**[HH:MM]** - Investigation Started
- [Who was paged]
- [Initial investigation steps]

**[HH:MM]** - Key Discovery
- [What was discovered]

**[HH:MM]** - Resolution Implemented
- [What fix was applied]
- [Why this approach was chosen]

**[HH:MM]** - Service Restored
- [Confirmation service was restored]
- [Validation performed]

## Root Cause Analysis

### What Happened
[Detailed technical explanation of what went wrong]

### Why It Happened
[Underlying causes - technical, process, or human factors]

### Contributing Factors
1. [Factor 1]
2. [Factor 2]
3. [Factor 3]

## Detection
### How Was the Incident Detected?
- [ ] Automated monitoring alert
- [ ] User report
- [ ] Internal discovery
- [ ] Other: [specify]

### Detection Effectiveness
**Time to Detect (TTD)**: [Duration from incident start to detection]
**Could we have detected this earlier?**: [Yes/No and explanation]

## Response
### What Went Well
1. [Thing that went well]
2. [Another thing that went well]

### What Didn't Go Well
1. [Issue during response]
2. [Another issue]

### Time to Resolution (TTR)
**Total TTR**: [Duration from detection to resolution]
**MTTR Goal**: [Your target MTTR]
**Met Goal?**: [Yes/No]

## Resolution
### Immediate Fix (Mitigation)
[What was done to immediately stop the incident]

### Permanent Fix
[What was/will be done to prevent recurrence]

## Action Items
| Action | Owner | Priority | Due Date | Status |
|--------|-------|----------|----------|--------|
| [Action item 1] | [@person] | High | YYYY-MM-DD | [ ] |
| [Action item 2] | [@person] | Medium | YYYY-MM-DD | [ ] |
| [Action item 3] | [@person] | Low | YYYY-MM-DD | [ ] |

### Prevent
Actions to prevent this incident from happening again:
- [ ] [Action to prevent]
- [ ] [Another preventive action]

### Detect
Actions to improve detection of similar issues:
- [ ] [Monitoring improvement]
- [ ] [Alerting enhancement]

### Respond
Actions to improve response to similar issues:
- [ ] [Runbook update]
- [ ] [Process improvement]

### Recover
Actions to improve recovery capabilities:
- [ ] [Automation]
- [ ] [Tool improvement]

## Lessons Learned
### What We Learned
1. [Lesson 1]
2. [Lesson 2]
3. [Lesson 3]

### System Improvements
- [Improvement 1]
- [Improvement 2]

### Process Improvements
- [Improvement 1]
- [Improvement 2]

## Supporting Information
### Related Incidents
- [Link to related incident 1]
- [Link to related incident 2]

### Relevant Documentation
- [Link to relevant runbook]
- [Link to architecture docs]
- [Link to monitoring dashboard]

### Metrics
- **MTBF (Mean Time Between Failures)**: [value]
- **MTTR (Mean Time To Repair)**: [value]
- **Error Budget Impact**: [percentage]

## Follow-up
- **Postmortem Review Date**: [Date to review action items]
- **Next Review**: [Date to check if fixes are effective]

## Appendix
### Logs
```
[Relevant log entries]
```

### Screenshots
[Any relevant screenshots or graphs]

### Communication
- **Internal Communication**: [Link to Slack thread, email, etc.]
- **External Communication**: [Link to status page, customer communication]

---

**Note**: This postmortem is blameless. The goal is to learn and improve, not to assign blame.
