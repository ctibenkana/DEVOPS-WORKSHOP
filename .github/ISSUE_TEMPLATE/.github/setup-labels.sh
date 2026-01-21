#!/bin/bash

# Labels Setup Script
# This script creates all standard labels for the MIS-UI repository
# Requires GitHub CLI (gh) to be installed and authenticated

set -e

echo "🏷️  Setting up Labels for MIS-UI Repository"
echo "=================================================="
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ Error: GitHub CLI (gh) is not installed."
    echo "Please install it from: https://cli.github.com/"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    echo "❌ Error: Not authenticated with GitHub CLI."
    echo "Please run: gh auth login"
    exit 1
fi

echo "Creating labels..."
echo ""

# Work Type Labels
echo "📋 Work Type Labels:"
echo "📦 Creating 'type: module' label..."
gh label create "type: module" \
    --color "1f6feb" \
    --description "New module or major component" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "✨ Creating 'type: feature' label..."
gh label create "type: feature" \
    --color "1f6feb" \
    --description "New functionality within existing modules" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "🐛 Creating 'type: bug' label..."
gh label create "type: bug" \
    --color "d73a4a" \
    --description "Something broken that needs fixing" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "🚀 Creating 'type: improvement' label..."
gh label create "type: improvement" \
    --color "0e8a16" \
    --description "Enhancement to existing functionality" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo ""
echo "🎯 Priority Labels:"
echo "🔴 Creating 'priority: high' label..."
gh label create "priority: high" \
    --color "b60205" \
    --description "Urgent or blocking" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "🟡 Creating 'priority: medium' label..."
gh label create "priority: medium" \
    --color "fbca04" \
    --description "Important but not blocking" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "🟢 Creating 'priority: low' label..."
gh label create "priority: low" \
    --color "c2e0c6" \
    --description "Nice to have" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo ""
echo "📊 Status Labels:"
echo "🚧 Creating 'status: blocked' label..."
gh label create "status: blocked" \
    --color "5319e7" \
    --description "Waiting on something external" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "🤝 Creating 'status: help-wanted' label..."
gh label create "status: help-wanted" \
    --color "0052cc" \
    --description "Need collaboration or input" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo ""
echo "👥 Work Style Labels:"
echo "👤 Creating 'work: solo' label..."
gh label create "work: solo" \
    --color "aaaaaa" \
    --description "Solo work" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "👥 Creating 'work: pair' label..."
gh label create "work: pair" \
    --color "aaaaaa" \
    --description "Pair programming" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo "👨‍👩‍👧‍👦 Creating 'work: team' label..."
gh label create "work: team" \
    --color "aaaaaa" \
    --description "Team effort" \
    --force 2>/dev/null && echo "   ✅ Created successfully" || echo "   ℹ️  Already exists"

echo ""
echo "=================================================="
echo "✅ All labels have been set up!"
echo ""
echo "You can view all labels in your repository's Labels page."
echo ""
echo "Next steps:"
echo "1. Update existing issues with appropriate labels"
echo "2. Use issue templates to automatically assign labels to new issues"
echo "3. See .github/WORK_TYPE_LABELS_GUIDE.md for more information"
