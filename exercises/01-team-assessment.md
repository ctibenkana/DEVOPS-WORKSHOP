# Exercise 1: Team Assessment (DORA Metrics)

## Goal

Baseline your team against the four DORA metrics and identify top improvement opportunities.

## Background

The DORA (DevOps Research and Assessment) team identified four key metrics that predict software delivery performance:

1. **Deployment Frequency** — How often code goes to production
2. **Lead Time for Changes** — Time from commit to running in production
3. **Change Failure Rate** — % of deployments causing incidents
4. **Mean Time to Restore** — Time to recover from incidents

## Steps

1. **Define terms** — What counts as a "deployment" and "incident" for your team?
2. **Collect data** — Gather last 30–90 days of metrics (use estimates if data is unavailable):
   - Deployment frequency (deployments/week)
   - Lead time (days from commit to production)
   - Change failure rate (% of deploys needing rollback or hotfix)
   - Mean time to restore (hours/minutes to fix incidents)
3. **Rate performance** — Use the scale below and write one sentence of evidence for each metric
4. **Identify constraints** — What's the single biggest bottleneck slowing delivery? What's the biggest source of risk?
5. **Design experiments** — Propose 2–3 improvements with owner, expected impact, and success metrics

## DORA Performance Scale

| Performance | Deploy Frequency | Lead Time | Failure Rate | MTTR |
|-------------|------------------|-----------|--------------|------|
| Elite | Multiple/day | < 1 hour | 0–5% | < 1 hour |
| High | Weekly–monthly | 1 day–1 week | 5–15% | < 1 day |
| Medium | Monthly–every 6 months | 1 week–1 month | 15–30% | 1 day–1 week |
| Low | < Every 6 months | > 1 month | > 30% | > 1 week |

## Deliverable

A one-page summary containing:

- Metric ratings with evidence
- Key constraints
- 2–3 improvement experiments (with owners and metrics)

## Resources

- `git checkout main` → `lab-solutions/01-devops-foundations/team-assessment-solution.md` (example)
- [DORA Metrics Guide](https://cloud.google.com/blog/products/devops-sre/using-the-four-keys-to-measure-your-devops-performance)
