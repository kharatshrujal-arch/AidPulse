# Update README with External Video Link
# Use after uploading video to YouTube, Google Drive, or Loom

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Update Video Link in README         ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "Where did you upload the video?" -ForegroundColor Yellow
Write-Host "  1. YouTube" -ForegroundColor White
Write-Host "  2. Google Drive" -ForegroundColor White
Write-Host "  3. Loom" -ForegroundColor White
Write-Host "  4. Other (custom link)`n" -ForegroundColor White

$choice = Read-Host "Enter choice (1-4)"

switch ($choice) {
    "1" {
        Write-Host "`n📺 YouTube Setup" -ForegroundColor Cyan
        $videoUrl = Read-Host "Paste your YouTube video URL (e.g., https://www.youtube.com/watch?v=xxxxx)"
        
        # Extract video ID
        if ($videoUrl -match 'watch\?v=([^&]+)') {
            $videoId = $matches[1]
            Write-Host "✅ Video ID: $videoId" -ForegroundColor Green
            
            # Create YouTube embed markdown
            $embedCode = @"
## Demo Video

<div align="center">

### 🎥 Full Application Walkthrough

[![AidPulse Demo](https://img.youtube.com/vi/$videoId/maxresdefault.jpg)](https://www.youtube.com/watch?v=$videoId)

**🎬 Click the image above to watch the full demo on YouTube**

</div>

> **Video demonstration includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
"@
            
            Write-Host "`n📝 Markdown code for README:" -ForegroundColor Yellow
            Write-Host $embedCode -ForegroundColor White
            
            Write-Host "`n💾 Save to file? (y/n)" -ForegroundColor Cyan
            $save = Read-Host
            if ($save -eq "y") {
                $embedCode | Out-File "video-embed-youtube.md" -Encoding UTF8
                Write-Host "✅ Saved to video-embed-youtube.md" -ForegroundColor Green
                Write-Host "Copy this content and replace the Demo Video section in README.md" -ForegroundColor Yellow
            }
        }
    }
    
    "2" {
        Write-Host "`n📦 Google Drive Setup" -ForegroundColor Cyan
        $driveLink = Read-Host "Paste your Google Drive share link"
        
        $embedCode = @"
## Demo Video

<div align="center">

### 🎥 Full Application Walkthrough

[**▶️ Watch Demo Video (Google Drive)**]($driveLink)

*66.75 MB • MP4 Format • Full HD Quality*

</div>

> **🎬 Video demonstration includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
"@
        
        Write-Host "`n📝 Markdown code for README:" -ForegroundColor Yellow
        Write-Host $embedCode -ForegroundColor White
        
        $embedCode | Out-File "video-embed-drive.md" -Encoding UTF8
        Write-Host "`n✅ Saved to video-embed-drive.md" -ForegroundColor Green
    }
    
    "3" {
        Write-Host "`n🌐 Loom Setup" -ForegroundColor Cyan
        $loomLink = Read-Host "Paste your Loom video link"
        
        $embedCode = @"
## Demo Video

<div align="center">

### 🎥 Full Application Walkthrough

[**▶️ Watch Demo Video on Loom**]($loomLink)

</div>

> **🎬 Video demonstration includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
"@
        
        Write-Host "`n📝 Markdown code:" -ForegroundColor Yellow
        Write-Host $embedCode -ForegroundColor White
        
        $embedCode | Out-File "video-embed-loom.md" -Encoding UTF8
        Write-Host "`n✅ Saved to video-embed-loom.md" -ForegroundColor Green
    }
    
    "4" {
        Write-Host "`n🔗 Custom Link Setup" -ForegroundColor Cyan
        $customLink = Read-Host "Paste your video link"
        
        $embedCode = @"
## Demo Video

<div align="center">

### 🎥 Full Application Walkthrough

[**▶️ Watch Demo Video**]($customLink)

</div>

> **🎬 Video demonstration includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
"@
        
        Write-Host "`n📝 Markdown code:" -ForegroundColor Yellow
        Write-Host $embedCode -ForegroundColor White
        
        $embedCode | Out-File "video-embed-custom.md" -Encoding UTF8
        Write-Host "`n✅ Saved to video-embed-custom.md" -ForegroundColor Green
    }
}

Write-Host "`n📋 Next Steps:" -ForegroundColor Cyan
Write-Host "  1. Open README.md" -ForegroundColor White
Write-Host "  2. Find the '## Demo Video' section" -ForegroundColor White
Write-Host "  3. Replace it with the code above" -ForegroundColor White
Write-Host "  4. Commit: git add README.md" -ForegroundColor White
Write-Host "  5. Commit: git commit -m 'Update video link'" -ForegroundColor White
Write-Host "  6. Push: git push steller3 main`n" -ForegroundColor White

Write-Host "✅ Done!`n" -ForegroundColor Green
