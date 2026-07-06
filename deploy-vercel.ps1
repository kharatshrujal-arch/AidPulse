# Deploy AidPulse to Vercel
# Automated deployment script

Write-Host "`n╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Deploy AidPulse to Vercel            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝`n" -ForegroundColor Cyan

# Check if Vercel CLI is installed
Write-Host "🔍 Checking Vercel CLI..." -ForegroundColor Yellow
try {
    $vercelVersion = vercel --version 2>&1
    Write-Host "✅ Vercel CLI installed: $vercelVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Vercel CLI not installed" -ForegroundColor Red
    Write-Host "`n📥 Installing Vercel CLI globally..." -ForegroundColor Yellow
    npm install -g vercel
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Vercel CLI installed successfully!" -ForegroundColor Green
    } else {
        Write-Host "❌ Installation failed. Install manually: npm install -g vercel" -ForegroundColor Red
        exit
    }
}

# Build the project first
Write-Host "`n🔨 Building project..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build failed! Fix errors and try again." -ForegroundColor Red
    exit
}

Write-Host "✅ Build successful!" -ForegroundColor Green

# Deploy options
Write-Host "`n📤 Choose deployment type:" -ForegroundColor Cyan
Write-Host "  1. Production deployment (aidpulse.vercel.app)" -ForegroundColor White
Write-Host "  2. Preview deployment (test first)" -ForegroundColor White
Write-Host "  3. Login to Vercel first" -ForegroundColor White

$choice = Read-Host "`nEnter choice (1-3)"

switch ($choice) {
    "1" {
        Write-Host "`n🚀 Deploying to production..." -ForegroundColor Green
        vercel --prod
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "`n✅ Deployed to production!" -ForegroundColor Green
            Write-Host "🌐 Your app is live!" -ForegroundColor Cyan
            Write-Host "`n📝 Copy your deployment URL and update README.md" -ForegroundColor Yellow
        }
    }
    "2" {
        Write-Host "`n🧪 Deploying preview..." -ForegroundColor Yellow
        vercel
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "`n✅ Preview deployed!" -ForegroundColor Green
            Write-Host "Test the preview URL, then run option 1 for production" -ForegroundColor Yellow
        }
    }
    "3" {
        Write-Host "`n🔐 Logging in to Vercel..." -ForegroundColor Cyan
        vercel login
        
        Write-Host "`n✅ Logged in! Run this script again to deploy." -ForegroundColor Green
    }
    default {
        Write-Host "`n❌ Invalid choice" -ForegroundColor Red
    }
}

Write-Host "`n📋 Next steps:" -ForegroundColor Cyan
Write-Host "  1. Copy your Vercel deployment URL" -ForegroundColor White
Write-Host "  2. Run: .\update-readme-with-vercel.ps1" -ForegroundColor White
Write-Host "  3. Paste your URL when prompted" -ForegroundColor White
Write-Host "  4. Commit and push changes`n" -ForegroundColor White
