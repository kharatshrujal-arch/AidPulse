# Update README with Vercel Deployment Link

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Add Vercel Link to README            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "📝 Enter your Vercel deployment URL:" -ForegroundColor Yellow
Write-Host "   (e.g., https://aidpulse.vercel.app or https://your-project.vercel.app)" -ForegroundColor White
$vercelUrl = Read-Host "`nVercel URL"

# Validate URL
if ($vercelUrl -notmatch "^https?://") {
    Write-Host "⚠️  Adding https:// prefix..." -ForegroundColor Yellow
    $vercelUrl = "https://$vercelUrl"
}

Write-Host "`n✅ URL: $vercelUrl" -ForegroundColor Green

# Create the deployment badge and section
$deploymentSection = @"

---

## 🚀 Live Demo

<div align="center">

### **[🌐 View Live Application]($vercelUrl)**

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/kharatshrujal-arch/Steller-3)

**Deployed on Vercel** | [Visit App]($vercelUrl)

</div>

> **Note:** Make sure you have Freighter wallet installed and set to Stellar Testnet to interact with the live application.

---
"@

Write-Host "`n📄 Generated Markdown:" -ForegroundColor Cyan
Write-Host $deploymentSection -ForegroundColor White

# Save to file
$deploymentSection | Out-File "vercel-deployment-section.md" -Encoding UTF8
Write-Host "`n💾 Saved to: vercel-deployment-section.md" -ForegroundColor Green

Write-Host "`n📋 Next Steps:" -ForegroundColor Cyan
Write-Host "  1. Open README.md" -ForegroundColor White
Write-Host "  2. Add the content from vercel-deployment-section.md" -ForegroundColor White
Write-Host "     - Place it right after the title/description section" -ForegroundColor Yellow
Write-Host "     - Or at the top of the 'Table of Contents' section" -ForegroundColor Yellow
Write-Host "  3. Commit: git add README.md vercel.json" -ForegroundColor White
Write-Host "  4. Commit: git commit -m 'Add Vercel deployment'" -ForegroundColor White
Write-Host "  5. Push: git push`n" -ForegroundColor White

Write-Host "✅ Done! Your README will have a live demo link!`n" -ForegroundColor Green
