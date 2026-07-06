# Fix README with Actual Vercel URL

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Update README with Vercel URL        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "📝 Enter your Vercel deployment URL:" -ForegroundColor Yellow
Write-Host "   (Example: https://steller-3.vercel.app)" -ForegroundColor Gray
$vercelUrl = Read-Host "`nVercel URL"

# Validate and format URL
if ($vercelUrl -notmatch "^https?://") {
    $vercelUrl = "https://$vercelUrl"
}

$vercelUrl = $vercelUrl.TrimEnd('/')

Write-Host "`n✅ Will use URL: $vercelUrl" -ForegroundColor Green

# Read current README
$readmePath = "README.md"
$readme = Get-Content $readmePath -Raw

# Replace placeholder URL with actual URL
$oldUrl = "https://your-app.vercel.app"
$newReadme = $readme -replace [regex]::Escape($oldUrl), $vercelUrl

# Save updated README
$newReadme | Set-Content $readmePath -NoNewline

Write-Host "✅ README.md updated!" -ForegroundColor Green

# Show what changed
Write-Host "`n📋 Changes made:" -ForegroundColor Cyan
Write-Host "  Old: $oldUrl" -ForegroundColor Red
Write-Host "  New: $vercelUrl" -ForegroundColor Green

# Git commands
Write-Host "`n📦 Commit changes?" -ForegroundColor Yellow
$commit = Read-Host "Commit and push? (y/n)"

if ($commit -eq "y") {
    git add README.md
    git commit -m "Update README with live Vercel deployment URL: $vercelUrl"
    
    Write-Host "`n📤 Push to GitHub?" -ForegroundColor Yellow
    $push = Read-Host "Push now? (y/n)"
    
    if ($push -eq "y") {
        git push steller3 main
        Write-Host "`n✅ Pushed to GitHub!" -ForegroundColor Green
    }
}

Write-Host "`n🎉 Done! Your README now has the live deployment link!`n" -ForegroundColor Green
Write-Host "View your updated README at:" -ForegroundColor Cyan
Write-Host "https://github.com/kharatshrujal-arch/Steller-3`n" -ForegroundColor White
