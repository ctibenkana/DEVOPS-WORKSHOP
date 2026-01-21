# Labels Guide

This document provides instructions for setting up and using standardized labels in the MIS-UI repository.

## Overview

The repository uses standardized labels to categorize and track issues:

### Work Type Labels
| Label | Color | Description |
|-------|-------|-------------|
| `type: module` | #1f6feb (blue) | New module or major component |
| `type: feature` | #1f6feb (blue) | New functionality within existing modules |
| `type: bug` | #d73a4a (red) | Something broken that needs fixing |
| `type: improvement` | #0e8a16 (green) | Enhancement to existing functionality |

### Priority Labels
| Label | Color | Description |
|-------|-------|-------------|
| `priority: high` | #b60205 (red) | Urgent or blocking |
| `priority: medium` | #fbca04 (yellow) | Important but not blocking |
| `priority: low` | #c2e0c6 (green) | Nice to have |

### Status Labels
| Label | Color | Description |
|-------|-------|-------------|
| `status: blocked` | #5319e7 (purple) | Waiting on something external |
| `status: help-wanted` | #0052cc (blue) | Need collaboration or input |

### Work Style Labels
| Label | Color | Description |
|-------|-------|-------------|
| `work: solo` | #aaaaaa (gray) | Solo work |
| `work: pair` | #aaaaaa (gray) | Pair programming |
| `work: team` | #aaaaaa (gray) | Team effort |

## Setting Up Labels in GitHub

### Option 1: Automatic Setup via GitHub Actions (Recommended)

The repository includes a GitHub Actions workflow that automatically syncs labels when changes are pushed to the main branch.

**Steps:**
1. Merge this PR to the main/master branch
2. The `sync-labels.yml` workflow will automatically run
3. Labels will be created/updated in the repository

### Option 2: Manual Setup via GitHub UI

If you prefer to create labels manually or the GitHub Actions approach doesn't work:

1. **Navigate to the repository's Labels page:**
   - Go to https://github.com/Uganda-Christian-University/MIS-UI
   - Click on "Issues" tab
   - Click on "Labels" button

2. **Create each label:** (12 total labels)
   
   **Work Type Labels:**
   - `type: module` | Color: `1f6feb` | Description: `New module or major component`
   - `type: feature` | Color: `1f6feb` | Description: `New functionality within existing modules`
   - `type: bug` | Color: `d73a4a` | Description: `Something broken that needs fixing`
   - `type: improvement` | Color: `0e8a16` | Description: `Enhancement to existing functionality`
   
   **Priority Labels:**
   - `priority: high` | Color: `b60205` | Description: `Urgent or blocking`
   - `priority: medium` | Color: `fbca04` | Description: `Important but not blocking`
   - `priority: low` | Color: `c2e0c6` | Description: `Nice to have`
   
   **Status Labels:**
   - `status: blocked` | Color: `5319e7` | Description: `Waiting on something external`
   - `status: help-wanted` | Color: `0052cc` | Description: `Need collaboration or input`
   
   **Work Style Labels:**
   - `work: solo` | Color: `aaaaaa` | Description: `Solo work`
   - `work: pair` | Color: `aaaaaa` | Description: `Pair programming`
   - `work: team` | Color: `aaaaaa` | Description: `Team effort`

### Option 3: Using GitHub CLI

If you have the GitHub CLI (`gh`) installed, you can run the setup script:

```bash
# Navigate to the repository directory
cd /path/to/MIS-UI

# Run the setup script
chmod +x .github/setup-labels.sh
./.github/setup-labels.sh
```

Or create labels manually with gh CLI (see `.github/setup-labels.sh` for all commands).

### Option 4: Using github-label-sync Tool

Install and use the `github-label-sync` npm package:

```bash
# Install github-label-sync globally
npm install -g github-label-sync

# Sync labels from the configuration file
github-label-sync --access-token YOUR_GITHUB_TOKEN Uganda-Christian-University/MIS-UI
```

## Using Labels

### Automatic Label Assignment

When creating issues using the provided templates, type labels are automatically assigned:

- **Bug Report** → automatically gets `type: bug` label
- **Feature Request** → automatically gets `type: feature` label
- **Epic (Module-level)** → automatically gets `type: module` label

### Manual Label Assignment

To manually add labels to an issue:

1. Open the issue
2. Click on the "Labels" section in the right sidebar
3. Select appropriate labels from each category
4. Click outside the labels dropdown to save

### Best Practices

1. **Every issue should have exactly one `type:` label** to clearly categorize the work type
2. **Choose the most appropriate type:**
   - Use `type: module` for large architectural changes or new major components (epics)
   - Use `type: feature` for new functionality within existing modules
   - Use `type: bug` for defects or broken functionality
   - Use `type: improvement` for enhancements to existing features

3. **Add priority labels as needed:**
   - `priority: high` for urgent or blocking issues
   - `priority: medium` for important but not blocking issues
   - `priority: low` for nice-to-have improvements

4. **Use status labels to track workflow:**
   - `status: blocked` when waiting on external dependencies
   - `status: help-wanted` when collaboration is needed

5. **Optionally add work style labels:**
   - `work: solo` for individual work
   - `work: pair` for pair programming
   - `work: team` for team collaboration

6. **Labels can be combined** for better tracking and filtering

## Filtering and Searching

You can filter issues by label:

**By Type:**
- All modules: https://github.com/Uganda-Christian-University/MIS-UI/labels/type%3A%20module
- All features: https://github.com/Uganda-Christian-University/MIS-UI/labels/type%3A%20feature
- All bugs: https://github.com/Uganda-Christian-University/MIS-UI/labels/type%3A%20bug
- All improvements: https://github.com/Uganda-Christian-University/MIS-UI/labels/type%3A%20improvement

**By Priority:**
- High priority: https://github.com/Uganda-Christian-University/MIS-UI/labels/priority%3A%20high
- Medium priority: https://github.com/Uganda-Christian-University/MIS-UI/labels/priority%3A%20medium
- Low priority: https://github.com/Uganda-Christian-University/MIS-UI/labels/priority%3A%20low

Or use search queries:
- `is:issue is:open label:"type: bug"` - All open bugs
- `is:issue label:"type: feature"` - All features (open and closed)
- `is:issue is:open label:"priority: high"` - All high priority open issues
- `is:issue label:"status: blocked"` - All blocked issues

## Maintaining Labels

### Updating Label Configuration

To modify labels:

1. Edit `.github/labels.yml`
2. Commit and push changes to main branch
3. The sync-labels workflow will automatically update labels

### Removing Old Labels

If you need to clean up old labels (like the previous "bug" or "Feature" labels):

1. Go to https://github.com/Uganda-Christian-University/MIS-UI/labels
2. Click on the label you want to delete
3. Click "Delete" button
4. Confirm the deletion

Note: Deleting a label will remove it from all issues.

## Troubleshooting

### Labels not syncing automatically

1. Check if the workflow ran: Go to Actions tab → "Sync Labels" workflow
2. If it failed, check the error logs
3. Ensure the `.github/labels.yml` file is valid YAML
4. Verify that GitHub Actions is enabled for the repository

### Labels not appearing on new issues

1. Verify the issue template frontmatter has correct `labels:` field
2. Check that label names match exactly (including spaces and colons)
3. Ensure labels exist in the repository before creating issues

## Support

For questions or issues with labels, please contact the repository maintainers or create an issue using the appropriate template.

---

**Last Updated:** 2026-01-18  
**Maintained by:** MIS-UI Development Team
