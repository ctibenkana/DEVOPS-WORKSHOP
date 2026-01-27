# Exercise 2: Postmortem Practice

## Goal

Practice blameless postmortems and writing actionable follow-ups.

## Scenario

Assume the service suffered a 30-minute outage during peak hours because a config change broke authentication. Customers saw 401 errors; engineers rolled back after 30 minutes.

## Steps

1. **Timeline** — Capture a concise timeline (what/when/who/impact). Keep facts and avoid blame.
2. **Root cause** — Write 1–2 paragraphs explaining what actually broke and why.
3. **Contributing factors** — Identify 3–5 factors (technical and process/human) that allowed the issue to reach production.
4. **Action items** — Draft 3–4 actions organized by Prevention, Detection, and Mitigation. Each action needs:
   - Owner
   - Due date
   - Success metric
5. **Customer update** — Write a short paragraph in plain language for customers.
6. **Format** — Use `templates/postmortem-template.md` (on main) to structure your write-up.

## Key Principles

- **Blameless** — Focus on systems and processes, not individuals
- **Actionable** — Every action item must have a measurable outcome
- **Learning** — What will we do differently next time?

## Deliverable

A completed postmortem document (1–2 pages) plus a short customer update paragraph (3–4 sentences).

## Resources

- `git checkout main` → `templates/postmortem-template.md` (template)
- `git checkout main` → `lab-solutions/01-devops-foundations/postmortem-solution.md` (example)
- `git checkout main` → `cheatsheets/oncall-first-10-minutes.md` (incident framing)
