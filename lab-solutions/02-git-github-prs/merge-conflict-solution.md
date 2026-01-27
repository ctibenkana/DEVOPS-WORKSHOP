# Merge Conflict Resolution - Solution

This is the solution for the "Resolve a Merge Conflict" exercise.

## The Scenario

You have two branches that modified the same file:
- `feature/add-logging` - Added logging to the API
- `feature/add-metrics` - Added metrics to the API

Both modified `index.js` in the same place.

## The Conflict

When you try to merge, you see:
```
<<<<<<< HEAD
// Logging middleware
app.use((req, res, next) => {
    console.log(`[LOG] ${req.method} ${req.path}`);
    next();
});
=======
// Metrics middleware  
app.use((req, res, next) => {
    metrics.requestCount++;
    next();
});
>>>>>>> feature/add-metrics
```

## Solution

We want BOTH features, so we keep both blocks:

```javascript
// Logging middleware
app.use((req, res, next) => {
    console.log(`[LOG] ${req.method} ${req.path}`);
    next();
});

// Metrics middleware  
app.use((req, res, next) => {
    metrics.requestCount++;
    next();
});
```

Or even better, combine them into one:

```javascript
// Logging and metrics middleware
app.use((req, res, next) => {
    console.log(`[LOG] ${req.method} ${req.path}`);
    metrics.requestCount++;
    next();
});
```

## Step-by-Step Resolution

```bash
# 1. Start the merge
git checkout main
git merge feature/add-metrics
# Conflict! Don't panic.

# 2. See what's conflicting
git status
# Shows: both modified: index.js

# 3. Open the file and look for conflict markers
#    <<<<<<< HEAD
#    =======
#    >>>>>>>

# 4. Edit the file to resolve (keep both, or combine)
#    Remove all conflict markers

# 5. Stage the resolved file
git add index.js

# 6. Complete the merge
git commit -m "Merge feature/add-metrics, combining with logging"

# 7. Verify everything works
npm test
```

## Key Points

1. **Don't panic** - Conflicts are normal
2. **Read both versions** - Understand what each change does
3. **Choose wisely** - Sometimes you want one, sometimes both, sometimes neither
4. **Test after** - Always verify the merged code works
5. **Communicate** - If unsure, talk to the person who wrote the other code
