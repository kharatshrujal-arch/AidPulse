# Get Vercel Deployment URL

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Get Your Vercel Deployment URL      ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "📋 How to find your Vercel deployment URL:`n" -ForegroundColor Yellow

Write-Host "Option 1: Vercel Dashboard" -ForegroundColor Cyan
Write-Host "  1. Go to: https://vercel.com/dashboard" -ForegroundColor White
Write-Host "  2. Find your 'Steller-3' or 'aidpulse' project" -ForegroundColor White
Write-Host "  3. Click on it" -ForegroundColor White
Write-Host "  4. Copy the URL from 'Domains' section`n" -ForegroundColor White

Write-Host "Option 2: Via CLI" -ForegroundColor Cyan
Write-Host "  vercel ls`n" -ForegroundColor White

Write-Host "Option 3: Check GitHub Repository" -ForegroundColor Cyan
Write-Host "  1. Go to: https://github.com/kharatshrujal-arch/Steller-3" -ForegroundColor White
Write-Host "  2. Look for 'Deployments' section (right side)" -ForegroundColor White
Write-Host "  3. Click on active deployment`n" -ForegroundColor White

Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "`nOnce you have the URL, run:" -ForegroundColor Green
Write-Host "  .\fix-readme-url.ps1`n" -ForegroundColor Cyan

# Try to get URL via Vercel CLI
Write-Host "Attempting to get URL via Vercel CLI..." -ForegroundColor Yellow
try {
    $projects = vercel ls 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n📦 Your Vercel projects:" -ForegroundColor Cyan
        Write-Host $projects
    } else {
        Write-Host "`n⚠️  Vercel CLI not found or not logged in" -ForegroundColor Yellow
        Write-Host "Install: npm install -g vercel" -ForegroundColor White
        Write-Host "Login: vercel login`n" -ForegroundColor White
    }
} catch {
    Write-Host "`n⚠️  Could not access Vercel CLI" -ForegroundColor Yellow
}

Write-Host "`n💡 Common Vercel URL formats:" -ForegroundColor Cyan
Write-Host "  • https://steller-3.vercel.app" -ForegroundColor Gray
Write-Host "  • https://steller-3-xyz123.vercel.app" -ForegroundColor Gray
Write-Host "  • https://aidpulse.vercel.app`n" -ForegroundColor Gray
