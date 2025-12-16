#!/bin/bash

# GitHub Repository Setup Script
# This script helps you create and push the project to GitHub

echo "🚀 Authentication & Access Control System - GitHub Setup"
echo "=================================================="

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) is not installed."
    echo "Please install it first: https://cli.github.com/"
    echo ""
    echo "Alternative: Create repository manually on GitHub and run:"
    echo "git remote add origin https://github.com/your-username/your-repo-name.git"
    echo "git push -u origin master"
    exit 1
fi

# Check if user is logged in to GitHub
if ! gh auth status &> /dev/null; then
    echo "🔐 Please authenticate with GitHub first:"
    echo "gh auth login"
    exit 1
fi

echo "✅ GitHub CLI found and authenticated"

# Get repository name
read -p "📝 Enter repository name (default: authentication-access-control-system): " REPO_NAME
REPO_NAME=${REPO_NAME:-authentication-access-control-system}

# Get repository description
read -p "📝 Enter repository description (default: Enterprise-grade authentication and access control system): " REPO_DESC
REPO_DESC=${REPO_DESC:-"Enterprise-grade authentication and access control system"}

# Check if repository should be public
read -p "🌍 Make repository public? (y/N): " IS_PUBLIC
IS_PUBLIC=${IS_PUBLIC:-n}

echo ""
echo "🔧 Creating GitHub repository..."
echo "Name: $REPO_NAME"
echo "Description: $REPO_DESC"
echo "Public: $IS_PUBLIC"
echo ""

# Create the repository
if [ "$IS_PUBLIC" = "y" ] || [ "$IS_PUBLIC" = "Y" ]; then
    gh repo create "$REPO_NAME" --description "$REPO_DESC" --public --source=. --remote=origin --push
else
    gh repo create "$REPO_NAME" --description "$REPO_DESC" --private --source=. --remote=origin --push
fi

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 SUCCESS! Repository created and pushed to GitHub!"
    echo ""
    echo "📍 Repository URL: https://github.com/$(gh api user --jq '.login')/$REPO_NAME"
    echo ""
    echo "🚀 Next steps:"
    echo "1. Visit your repository: https://github.com/$(gh api user --jq '.login')/$REPO_NAME"
    echo "2. Add README.md if not automatically added"
    echo "3. Configure GitHub Pages for documentation (optional)"
    echo "4. Set up GitHub Actions for CI/CD (optional)"
    echo ""
    echo "📖 Don't forget to update the repository URL in package.json!"
    echo ""
    echo "🏃‍♂️ Your project is now live on GitHub! 🎊"
else
    echo ""
    echo "❌ Failed to create repository. Please check the error above."
    echo ""
    echo "Manual setup:"
    echo "1. Go to https://github.com/new"
    echo "2. Create repository named: $REPO_NAME"
    echo "3. Run these commands:"
    echo "   git remote add origin https://github.com/your-username/$REPO_NAME.git"
    echo "   git push -u origin master"
fi