# Setup Git LFS for Large Video Files
# This allows you to upload files larger than 25MB to GitHub

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Git LFS Setup for Large Files       ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Check if Git LFS is installed
Write-Host "🔍 Checking Git LFS installation..." -ForegroundColor Yellow
$lfsInstalled = git lfs version 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Git LFS not installed" -ForegroundColor Red
    Write-Host "`n📥 Installing Git LFS..." -ForegroundColor Yellow
    Write-Host "Option 1: Download from https://git-lfs.github.com/" -ForegroundColor White
    Write-Host "Option 2: Install via Chocolatey: choco install git-lfs" -ForegroundColor White
    Write-Host "Option 3: Install via Scoop: scoop install git-lfs`n" -ForegroundColor White
    
    $install = Read-Host "Do you want to install via Chocolatey? (y/n)"
    if ($install -eq "y") {
        choco install git-lfs -y
    } else {
        Write-Host "Please install Git LFS manually and run this script again" -ForegroundColor Yellow
        exit
    }
}

Write-Host "✅ Git LFS is installed: $lfsInstalled" -ForegroundColor Green

# Initialize Git LFS
Write-Host "`n🔧 Initializing Git LFS..." -ForegroundColor Yellow
git lfs install

# Track video files
Write-Host "📹 Tracking video files with Git LFS..." -ForegroundColor Yellow
git lfs track "*.mp4"
git lfs track "vedio/*.mp4"

# Add .gitattributes
Write-Host "📝 Adding .gitattributes..." -ForegroundColor Yellow
git add .gitattributes

# Show what's tracked
Write-Host "`n📋 Currently tracked patterns:" -ForegroundColor Cyan
git lfs track

# Commit the LFS setup
Write-Host "`n💾 Committing LFS configuration..." -ForegroundColor Yellow
git add vedio/demo.mp4
git commit -m "Add Git LFS tracking for video files"

Write-Host "`n✅ Git LFS Setup Complete!" -ForegroundColor Green
Write-Host "`n📤 Now you can push:" -ForegroundColor Cyan
Write-Host "  git push steller3 main" -ForegroundColor White
Write-Host "`nOr run: .\push-to-github.ps1`n" -ForegroundColor White
