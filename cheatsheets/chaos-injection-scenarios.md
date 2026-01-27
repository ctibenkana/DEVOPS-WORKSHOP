# Chaos Injection Scenarios - Day 5 Capstone

Real incident simulation with escalating failures. This teaches prioritization under pressure.

## 🎯 Purpose

In real incidents:
1. One thing breaks
2. You start fixing it
3. Something ELSE breaks
4. Now you're managing two fires

This is stressful but realistic. This exercise teaches:
- Incident prioritization
- Communication under pressure
- Knowing when to escalate
- Post-incident learning

---

## 🔥 Scenario: The Cascading Failure

### Timeline

| Time | Event | What Participants See |
|------|-------|----------------------|
| T+0 | Alert fires | "API Response Time > 5s" |
| T+5m | Students investigating | Looking at logs, metrics |
| T+8m | **CHAOS INJECTION** | Database connection failures appear |
| T+12m | Students now have two problems | Original + DB issues |
| T+15m | Resolution path becomes clear | Must prioritize DB first |

### Instructor Notes

**At T+0**: Trigger the first alert
- Inject latency into the API (see scripts below)
- Let students start investigating

**At T+8m**: Inject the second failure
- This is the "chaos moment"
- Don't announce it - let them discover it
- Watch how they handle two simultaneous issues

**At T+15m**: Guide toward resolution
- If they're stuck, ask: "Which problem would cause more damage if left unfixed?"
- Answer: DB issues (data loss risk) > API latency

---

## 📜 Chaos Injection Scripts

### Script 1: API Latency Injection

```bash
#!/bin/bash
# chaos-api-latency.sh
# Injects 5-second latency into API responses

echo "🔥 Injecting API latency..."

# Option A: If using Docker
docker exec simple-api sh -c 'apk add --no-cache iproute2 && tc qdisc add dev eth0 root netem delay 5000ms'

# Option B: Modify the API code (pre-prepared branch)
# git checkout chaos/api-latency

echo "API latency injection active. Responses will be slow."
```

### Script 2: Database Connection Failure

```bash
#!/bin/bash
# chaos-db-failure.sh
# Simulates database connection failures

echo "🔥 Injecting database failures..."

# Option A: Kill the database container
docker stop workshop-db

# Option B: Network partition
docker network disconnect workshop-network workshop-db

echo "Database is now unreachable."
```

### Script 3: Combined Chaos (For Advanced Groups)

```bash
#!/bin/bash
# chaos-full-scenario.sh
# The complete cascading failure scenario

echo "Starting chaos scenario..."

# Phase 1: API latency
./chaos-api-latency.sh
echo "Phase 1 active. Waiting 8 minutes for Phase 2..."

sleep 480  # 8 minutes

# Phase 2: Database failure
./chaos-db-failure.sh
echo "Phase 2 active. Full chaos scenario running."

echo ""
echo "To end scenario:"
echo "  ./chaos-cleanup.sh"
```

### Cleanup Script

```bash
#!/bin/bash
# chaos-cleanup.sh
# Removes all chaos injections

echo "🧹 Cleaning up chaos..."

# Remove network latency
docker exec simple-api tc qdisc del dev eth0 root 2>/dev/null || true

# Restore database
docker start workshop-db
docker network connect workshop-network workshop-db

echo "✅ Chaos cleanup complete. Services restored."
```

---

## 🎓 Facilitation Guide

### Before the Exercise

1. **Prep the environment** - Have chaos scripts ready
2. **Brief the observers** - TAs/helpers know the plan
3. **Set expectations** - "Expect surprises"
4. **Start recording** - For postmortem review

### During the Exercise

**T+0 to T+5**: First Alert
- Let students work independently
- Note who checks what first
- Don't give hints yet

**T+5 to T+8**: Building Confidence
- Students may think they've found the issue
- Let them continue
- This makes the second failure more impactful

**T+8**: Second Failure Injection
- Watch faces - moment of realization
- Note who notices first
- Observe team communication

**T+8 to T+15**: Two-Fire Management
- This is the core learning moment
- Who takes charge?
- How do they prioritize?
- Do they communicate status?

**T+15+**: Resolution
- Guide if needed: "What's the higher priority?"
- Celebrate when they figure it out
- Start cleanup once resolved

### After the Exercise

**Immediate Debrief (10 min)**
1. How did that feel?
2. When did you realize there were two problems?
3. How did you decide what to fix first?

**Postmortem (30 min)**
Use the postmortem template to document:
- Timeline of events
- What went well
- What could improve
- Action items

---

## 🎲 Chaos Variations

### Level 1: Single Failure (Warmup)
- Just the API latency
- Good for first-time incident responders

### Level 2: Cascading Failure (Standard)
- API latency → Database failure
- The main exercise

### Level 3: Chaos Engineering (Advanced)
- Random failures throughout
- Include red herrings
- Add external dependencies failing

### Level 4: Communication Chaos
- Split the team across rooms
- Limit communication to Slack only
- Add "management asking for updates" role

---

## 📋 Evaluation Rubric

| Criteria | Points | Notes |
|----------|--------|-------|
| Acknowledged first alert promptly | 10 | < 2 min response |
| Communicated status to team | 10 | Posted in incident channel |
| Recognized second failure | 15 | Noticed within 5 min |
| Prioritized correctly | 20 | DB before latency |
| Kept stakeholders informed | 10 | Regular updates |
| Resolved issues | 20 | Both problems fixed |
| Documented in postmortem | 15 | Complete and honest |

---

## 🧠 Key Learning Points

1. **Incidents rarely come alone** - Cascade failures are common
2. **Prioritize by impact** - What causes more damage?
3. **Communicate constantly** - Silence is scary
4. **Document everything** - Memory is unreliable
5. **No blame** - Focus on systems, not people

---

## 📝 Student Handout

Give this to students before starting:

> ### Incident Response Exercise
>
> You will experience a simulated production incident.
> 
> **Your goals:**
> 1. Acknowledge alerts quickly
> 2. Investigate the issue
> 3. Communicate with your team
> 4. Resolve the problem
> 5. Document what happened
>
> **Expect the unexpected.**
>
> Use the runbook and cheatsheets. Ask for help when stuck.
> Remember: this is practice. It's safe to fail here.
