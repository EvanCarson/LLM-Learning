#!/bin/bash
# 🚀 Initialize this repo and push to GitHub
# Usage: ./SETUP.sh <your-github-username>

set -e

if [ -z "$1" ]; then
  echo "Usage: ./SETUP.sh <your-github-username>"
  exit 1
fi

USERNAME=$1
REPO_NAME="llm-from-scratch-roadmap"

echo "🔧 Initializing git repo..."
git init
git add .
git commit -m "Initial commit: LLM-from-scratch learning roadmap"
git branch -M main

echo ""
echo "✅ Local repo ready!"
echo ""
echo "📌 Next steps to push to GitHub:"
echo ""
echo "  1. Create a new repo at: https://github.com/new"
echo "     - Repository name: $REPO_NAME"
echo "     - Visibility: Private (recommended) or Public"
echo "     - DO NOT initialize with README, .gitignore, or license"
echo ""
echo "  2. Connect and push:"
echo "     git remote add origin https://github.com/$USERNAME/$REPO_NAME.git"
echo "     git push -u origin main"
echo ""
echo "  3. Or use GitHub CLI (if installed):"
echo "     gh repo create $REPO_NAME --private --source=. --push"
echo ""
