# Setup Git Hooks - Run this script to install security hooks
# Usage: .\setup-git-hooks.ps1

Write-Host "Setting up Git security hooks..." -ForegroundColor Cyan
Write-Host ""

# Check if we're in a git repository
if (-not (Test-Path ".git")) {
    Write-Host "Error: Not in a git repository root!" -ForegroundColor Red
    Write-Host "Please run this script from the repository root directory." -ForegroundColor Yellow
    exit 1
}

# Check if hooks directory exists
if (-not (Test-Path ".git\hooks")) {
    Write-Host "Creating hooks directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path ".git\hooks" -Force | Out-Null
}

# Verify pre-commit hook exists
if (Test-Path ".git\hooks\pre-commit") {
    Write-Host "Pre-commit hook found!" -ForegroundColor Green
} else {
    Write-Host "Pre-commit hook not found!" -ForegroundColor Red
    Write-Host "Expected location: .git\hooks\pre-commit" -ForegroundColor Yellow
    exit 1
}

# On Windows, Git Bash will handle the bash script automatically
Write-Host "Git hooks are ready!" -ForegroundColor Green
Write-Host ""
Write-Host "What is protected:" -ForegroundColor Cyan
Write-Host "  - .env files (blocks commit)" -ForegroundColor Yellow
Write-Host "  - MongoDB connection strings with credentials (blocks commit)" -ForegroundColor Yellow
Write-Host "  - Hardcoded passwords/secrets (warning)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Test the hook:" -ForegroundColor Cyan
Write-Host "  git add backend/.env" -ForegroundColor Gray
Write-Host "  git commit -m test" -ForegroundColor Gray
Write-Host "  (Should block the commit)" -ForegroundColor Gray
Write-Host ""
Write-Host "To bypass (emergency only):" -ForegroundColor Cyan
Write-Host "  git commit --no-verify -m message" -ForegroundColor Gray
Write-Host ""
Write-Host "Setup complete! Your repository is now protected." -ForegroundColor Green

