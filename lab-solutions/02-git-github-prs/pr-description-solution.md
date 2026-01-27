# Module 02: PR Description Solution

This is the solution for the "Write a Good PR Description" exercise.

## The Exercise

You were asked to write a pull request description for adding a new feature to the simple-api.

## Solution

```markdown
## Summary

Add task completion toggle endpoint to the Simple API. This allows users to mark tasks as complete or incomplete.

## Changes

- Added `PATCH /tasks/:id` endpoint to update task status
- Added `completed` field validation
- Added tests for the new endpoint

## Testing Done

- [x] Unit tests pass locally
- [x] Manual testing with curl:
  ```bash
  # Create a task
  curl -X POST http://localhost:3000/tasks \
    -H "Content-Type: application/json" \
    -d '{"title": "Test task"}'
  
  # Mark as complete
  curl -X PATCH http://localhost:3000/tasks/{id} \
    -H "Content-Type: application/json" \
    -d '{"completed": true}'
  ```
- [x] Verified health endpoint still works

## Screenshots

Not applicable - API changes only.

## Checklist

- [x] Code follows project style guidelines
- [x] Tests added for new functionality
- [x] Documentation updated (README.md)
- [x] No breaking changes to existing endpoints
```

## Why This Works

1. **Clear Summary**: One sentence explaining what and why
2. **Specific Changes**: Bulleted list of what was modified
3. **Evidence of Testing**: Shows reviewer you tested your work
4. **Checklist**: Makes review faster, shows you did your homework

## Common Mistakes

❌ "Fixed the thing" - Too vague
❌ No testing evidence - Reviewer has to trust blindly
❌ Wall of text - Hard to scan quickly
❌ Missing context - Reviewer doesn't know the "why"
