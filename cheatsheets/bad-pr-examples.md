# Bad PR Examples - Teaching Resource

Real examples of what NOT to do in pull requests. Use these for Day 2 discussions.

## 🎯 Purpose

Nothing teaches "what not to do" better than real examples. These are anonymized or public examples of problematic PRs that we can learn from.

## 📚 Examples to Discuss

---

### Example 1: The "Trust Me" PR

**The PR:**
```
Title: Fixed stuff
Description: (empty)
Files changed: 47
```

**Discussion Questions:**
1. Would you merge this? Why not?
2. What information is missing?
3. How would you ask for improvements?

**What's Wrong:**
- No description of what was changed
- No explanation of WHY
- 47 files is too many for one review
- No testing evidence

**Better Version:**
```
Title: Fix user authentication timeout issue

## Summary
Users were being logged out after 5 minutes due to a misconfigured 
session timeout. Changed from 5 minutes to 24 hours.

## Changes
- Updated session config in `config/auth.js`
- Added session timeout to environment variables
- Added tests for session expiry

## Testing
- Verified sessions persist for 1 hour in dev
- Existing tests pass
```

---

### Example 2: The "War and Peace" PR

**The PR:**
```
Title: Q4 refactor project

Description: [3,000 words explaining every file...]

Files changed: 234
Lines added: 12,547
Lines removed: 8,932
```

**Discussion Questions:**
1. How long would this take to review?
2. What are the risks of merging this?
3. How could this have been split up?

**What's Wrong:**
- Too large to review effectively
- If something breaks, hard to find the cause
- Blocks other work until merged
- Reviewer fatigue leads to "LGTM" without real review

**Better Approach:**
Split into 10-15 smaller PRs:
1. PR 1: Rename classes for consistency
2. PR 2: Extract authentication module
3. PR 3: Update API endpoints
4. etc.

---

### Example 3: The "Commented Code" PR

**The PR includes:**
```javascript
function calculateTotal(items) {
    // const total = 0;
    // for (let i = 0; i < items.length; i++) {
    //     total += items[i].price;
    // }
    // return total;
    
    // New implementation
    // TODO: maybe use reduce?
    // Actually let's try this:
    return items.reduce((sum, item) => sum + item.price, 0);
}
```

**What's Wrong:**
- Commented-out code should be deleted, not committed
- Git history preserves old code if needed
- Comments show uncertainty - resolve before merging
- TODOs should be issues, not code comments

**Better Version:**
```javascript
function calculateTotal(items) {
    return items.reduce((sum, item) => sum + item.price, 0);
}
```

---

### Example 4: The "Secret Leak" PR

**The PR includes:**
```javascript
const config = {
    apiKey: 'sk-1234567890abcdef',
    databaseUrl: 'postgres://admin:password123@db.example.com/prod',
    awsSecret: 'AKIAIOSFODNN7EXAMPLE'
};
```

**Discussion Questions:**
1. What's the immediate action needed?
2. How could this have been prevented?
3. What's the blast radius?

**What's Wrong:**
- Secrets should NEVER be in code
- These credentials are now in Git history forever
- Even if you delete the file, the secret persists
- Requires rotating ALL exposed credentials

**Prevention:**
- Use environment variables
- Use `.gitignore` for `.env` files
- Use secret scanning tools in CI
- Pre-commit hooks to detect secrets

---

### Example 5: The "Works on My Machine" PR

**The PR:**
```
Title: Add user profile feature

Testing: Works on my machine ✓
```

**What's Wrong:**
- No CI/CD evidence
- No information about environment
- No test cases provided
- "Works on my machine" is not a testing strategy

**Better Version:**
```
Title: Add user profile feature

## Testing Done
- [x] Unit tests added (see `tests/profile.test.js`)
- [x] CI pipeline passed ✓
- [x] Tested manually in staging environment
- [x] Tested in Chrome, Firefox, Safari
```

---

### Example 6: Famous Public Examples

**Left-pad Incident (2016)**
- 11 lines of code removed from npm
- Broke thousands of projects including React and Babel
- Discussion: What if this was a PR review situation?

**Heartbleed (OpenSSL)**
- Missing bounds check in a PR
- Affected millions of servers
- Discussion: How could code review have caught this?

**GitHub Search:**
Look for these in public repos:
- "LGTM" on 500+ line PRs
- PRs with no description
- PRs that reverted other PRs immediately

---

## 🎓 Teaching Tips

### For Instructors

1. **Don't shame** - These are learning examples, not gotchas
2. **Ask "why"** - Why do people write bad PRs?
3. **Show empathy** - Everyone has written bad PRs under pressure
4. **Focus on process** - What systems prevent bad PRs?

### Discussion Framework

For each example, ask:
1. What's wrong with this PR?
2. Why might someone have done this?
3. How would you respond as a reviewer?
4. What process changes would help?

### Activity: PR Review Role-Play

1. Split into pairs
2. One person is the author, one is the reviewer
3. Author explains the "bad PR"
4. Reviewer gives constructive feedback
5. Switch roles

---

## 📝 Exercise: Write a Good Review Comment

Given this bad PR:
```
Title: fix
Description: fixed the bug
Files: index.js (47 lines changed)
```

Write a review comment that:
- Is respectful and constructive
- Asks for specific information
- Explains WHY more information is needed
- Offers to help

**Example Good Response:**
```
Thanks for the fix! Before I can review this properly, could you help 
me understand a few things?

1. What bug does this fix? (Maybe link to the issue?)
2. What was the root cause?
3. How did you test this?

This will help me give you better feedback and make sure we don't 
accidentally break anything. Happy to hop on a call if it's easier 
to explain verbally!
```
