# Exercise 3: Value Stream Mapping

## Goal

Map how code moves to production, spot delays, and propose improvements.

## Steps

1. **Define boundaries** — Start: idea/story. End: live in production. Mark each step in between.
2. **Draw the flow** — Create a visual map showing:
   - Each step (idea → dev → review → CI → deploy → validate)
   - Owners and tools at each step
   - Handoffs between teams
3. **Measure delays** — For each step, capture:
   - **Lead time** (active work time)
   - **Wait time** (time waiting for next step)
   - **Rework %** (how often work loops back)
4. **Mark pain points** — Highlight:
   - Long wait times or queues
   - Frequent handoffs
   - Unclear ownership
   - Flaky tests or manual gates
   - High rework rates
5. **Propose improvements** — Draft 2–3 specific improvements with:
   - Problem statement
   - Proposed solution
   - Expected impact (quantified)
   - Success metrics
   - Owner and timeline

## Example Flow

```text
Idea → Backlog (wait 3d) → Dev (work 2d) → Code Review (wait 1d) → 
CI/CD (work 15m) → Staging (wait 2d for QA) → Approval (wait 1d) → 
Production (work 10m) → Validate (work 15m)
```

## Deliverable

One-page map (whiteboard photo, diagram, or table) showing:

- Complete flow from idea to production
- Lead time and wait time for each step
- Top 2–3 improvement proposals with metrics

## Resources

- `git checkout main` → `lab-solutions/01-devops-foundations/value-stream-mapping-solution.md` (example)
- [Value Stream Mapping Guide](https://www.lean.org/lexicon-terms/value-stream-mapping/)
