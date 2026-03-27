#!/bin/zsh
# Deployment script for Fourmula.ai landing page
# This script initializes a git repo and helps you push to GitHub

set -e

echo "🚀 Fourmula.ai Deployment Helper"
echo ""

# Check if in correct directory
if [[ ! -f "index.html" ]]; then
  echo "❌ Error: index.html not found. Please run this script from the fourmula-ai directory."
  exit 1
fi

# Initialize git if not already
if [[ ! -d ".git" ]]; then
  echo "📦 Initializing git repository..."
  git init
  git add .
  git commit -m "Initial commit: Fourmula.ai landing page"
else
  echo "📦 Git repository already exists. Committing changes..."
  git add .
  git commit -m "Update Fourmula.ai landing page"
fi

echo ""
echo "✅ Local git repository ready."
echo ""
echo "Next steps:"
echo "1. Create a new repository on GitHub (https://github.com/new)"
echo "   - Repository name: fourmula-ai (or your preferred name)"
echo "   - Choose Public or Private"
echo "   - Do NOT initialize with README, .gitignore, or license"
echo ""
echo "2. Link your local repo to GitHub (run one of these):"
echo ""
echo "   For HTTPS (will prompt for credentials):"
echo "   git remote add origin https://github.com/<your-username>/<repo-name>.git"
echo "   git push -u origin main"
echo ""
echo "   For SSH (requires SSH key setup):"
echo "   git remote add origin git@github.com:<your-username>/<repo-name>.git"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   - Go to your repo Settings → Pages"
echo "   - Set 'Source' to 'GitHub Actions' (recommended) or 'main branch'"
echo "   - Save"
echo ""
echo "4. Your site will be live at:"
echo "   https://<your-username>.github.io/<repo-name>/"
echo ""
echo "Or with a custom domain: add a CNAME file and configure DNS."
echo ""
echo "📄 See README.md for more details."
