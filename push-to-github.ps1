# Push to Steller-3 Repository
# Run this script after you have access to the repository

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Push to Steller-3 Repository Script  ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Check current status
Write-Host "📊 Checking git status..." -ForegroundColor Yellow
git status --short

Write-Host "`n📦 Files in commit:" -ForegroundColor Yellow
git log --oneline -1

Write-Host "`n🔗 Current remotes:" -ForegroundColor Yellow
git remote -v

# Ask user which method to use
Write-Host "`n📤 Choose upload method:" -ForegroundColor Cyan
Write-Host "  1. Push to steller3 remote (requires access)" -ForegroundColor White
Write-Host "  2. Push to origin (your repository)" -ForegroundColor White
Write-Host "  3. Create new branch and push" -ForegroundColor White
Write-Host "  4. Exit" -ForegroundColor White

$choice = Read-Host "`nEnter choice (1-4)"

switch ($choice) {
    "1" {
        Write-Host "`n🚀 Pushing to steller3/main..." -ForegroundColor Green
        git push steller3 main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Successfully pushed to https://github.com/kharatshrujal-arch/Steller-3" -ForegroundColor Green
            Write-Host "🌐 View at: https://github.com/kharatshrujal-arch/Steller-3" -ForegroundColor Cyan
        } else {
            Write-Host "❌ Push failed. Check permissions or see UPLOAD_TO_GITHUB.md" -ForegroundColor Red
        }
    }
    "2" {
        Write-Host "`n🚀 Pushing to origin/main..." -ForegroundColor Green
        git pull origin main --rebase
        git push origin main
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Successfully pushed to your repository" -ForegroundColor Green
        }
    }
    "3" {
        $branchName = Read-Host "Enter new branch name (e.g., add-media)"
        Write-Host "`n🌿 Creating branch: $branchName" -ForegroundColor Green
        git checkout -b $branchName
        git push steller3 $branchName
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Branch pushed! Now create a Pull Request on GitHub" -ForegroundColor Green
            Write-Host "🌐 Go to: https://github.com/kharatshrujal-arch/Steller-3/pulls" -ForegroundColor Cyan
        }
    }
    "4" {
        Write-Host "`n👋 Exiting..." -ForegroundColor Yellow
        exit
    }
    default {
        Write-Host "`n❌ Invalid choice" -ForegroundColor Red
    }
}

Write-Host "`n📁 Uploaded files include:" -ForegroundColor Cyan
Write-Host "  • vedio/demo.mp4 (70 MB)" -ForegroundColor White
Write-Host "  • photo/UI.png, UI-2.png, UI-3.png" -ForegroundColor White
Write-Host "  • README.md (with screenshots & video)" -ForegroundColor White
Write-Host "  • Documentation files" -ForegroundColor White

Write-Host "`n✅ Done!`n" -ForegroundColor Green
