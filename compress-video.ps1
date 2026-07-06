# Compress Video to Under 25MB for GitHub
# Requires FFmpeg (https://ffmpeg.org/download.html)

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Video Compression Script             ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

$inputVideo = "vedio\demo.mp4"
$outputVideo = "vedio\demo-compressed.mp4"

# Check if FFmpeg is installed
Write-Host "🔍 Checking FFmpeg installation..." -ForegroundColor Yellow
try {
    $ffmpegVersion = ffmpeg -version 2>&1 | Select-Object -First 1
    Write-Host "✅ FFmpeg found: $ffmpegVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ FFmpeg not installed" -ForegroundColor Red
    Write-Host "`n📥 Install FFmpeg:" -ForegroundColor Yellow
    Write-Host "  Option 1: Download from https://ffmpeg.org/download.html" -ForegroundColor White
    Write-Host "  Option 2: choco install ffmpeg" -ForegroundColor White
    Write-Host "  Option 3: scoop install ffmpeg`n" -ForegroundColor White
    exit
}

# Get current video size
$currentSize = (Get-Item $inputVideo).Length / 1MB
Write-Host "`n📊 Current video size: $([math]::Round($currentSize, 2)) MB" -ForegroundColor Yellow

# Compress video
Write-Host "`n🎬 Compressing video (this may take a few minutes)..." -ForegroundColor Cyan
Write-Host "Target: Under 25 MB for GitHub" -ForegroundColor White

# Compression command - high quality, smaller size
ffmpeg -i $inputVideo -vcodec libx264 -crf 28 -preset medium -vf "scale=1280:-2" -b:a 128k $outputVideo -y

if ($LASTEXITCODE -eq 0) {
    $newSize = (Get-Item $outputVideo).Length / 1MB
    Write-Host "`n✅ Compression complete!" -ForegroundColor Green
    Write-Host "📊 New video size: $([math]::Round($newSize, 2)) MB" -ForegroundColor Yellow
    
    if ($newSize -lt 25) {
        Write-Host "✅ Video is now under 25 MB!" -ForegroundColor Green
        
        # Replace original with compressed version
        $replace = Read-Host "`nReplace original with compressed version? (y/n)"
        if ($replace -eq "y") {
            Remove-Item $inputVideo
            Rename-Item $outputVideo "demo.mp4"
            Write-Host "✅ Replaced! Now you can upload to GitHub" -ForegroundColor Green
            
            # Update git
            git add vedio/demo.mp4
            git commit -m "Compress demo video to under 25MB for GitHub"
            Write-Host "`n📤 Ready to push! Run: git push steller3 main" -ForegroundColor Cyan
        } else {
            Write-Host "📁 Compressed video saved as: $outputVideo" -ForegroundColor Yellow
            Write-Host "You can manually rename it later" -ForegroundColor White
        }
    } else {
        Write-Host "⚠️  Video still over 25 MB. Try uploading to YouTube or Google Drive instead." -ForegroundColor Yellow
    }
} else {
    Write-Host "❌ Compression failed" -ForegroundColor Red
}

Write-Host ""
