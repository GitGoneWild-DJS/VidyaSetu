#!/bin/bash
# Setup Git Hooks - Run this script to install security hooks
# Usage: ./setup-git-hooks.sh

echo "🔧 Setting up Git security hooks..."
echo ""

# Check if we're in a git repository
if [ ! -d ".git" ]; then
    echo "❌ Error: Not in a git repository root!"
    echo "   Please run this script from the repository root directory."
    exit 1
fi

# Check if hooks directory exists
if [ ! -d ".git/hooks" ]; then
    echo "📁 Creating hooks directory..."
    mkdir -p .git/hooks
fi

# Verify pre-commit hook exists
if [ -f ".git/hooks/pre-commit" ]; then
    echo "✅ Pre-commit hook found!"

    # Make it executable
    chmod +x .git/hooks/pre-commit
    echo "✅ Made pre-commit hook executable"
else
    echo "❌ Pre-commit hook not found!"
    echo "   Expected location: .git/hooks/pre-commit"
    exit 1
fi

echo ""
echo "✅ Git hooks are ready!"
echo ""
echo "📋 What's protected:"
echo "   • .env files (blocks commit)"
echo "   • MongoDB connection strings with credentials (blocks commit)"
echo "   • Hardcoded passwords/secrets (warning)"
echo ""
echo "🧪 Test the hook:"
echo "   git add backend/.env"
echo "   git commit -m 'test'"
echo "   (Should block the commit)"
echo ""
echo "💡 To bypass (emergency only):"
echo "   git commit --no-verify -m 'message'"
echo ""
echo "✅ Setup complete! Your repository is now protected."
