#!/bin/bash
echo "DevOps Workshop - Setup Verification"
echo "====================================="

check() {
    if $1 &>/dev/null; then echo "✅ $2"; else echo "❌ $2"; fi
}

check "git --version" "Git installed"
check "docker --version" "Docker installed"
check "docker info" "Docker running"
check "node --version" "Node.js installed"

echo ""
ssh -T git@github.com 2>&1 | grep -q "successfully" && echo "✅ GitHub SSH" || echo "⚠️  Check GitHub SSH"
