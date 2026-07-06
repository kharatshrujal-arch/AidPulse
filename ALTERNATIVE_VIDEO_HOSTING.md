# Alternative Video Hosting Solutions

Since your demo video (66.75 MB) exceeds GitHub's 25 MB limit, here are the best alternatives:

---

## 🎥 Option 1: YouTube (Recommended - Professional)

### Steps:
1. Go to [YouTube Studio](https://studio.youtube.com)
2. Click "Create" → "Upload videos"
3. Select `vedio/demo.mp4`
4. **Visibility**: Choose "Unlisted" (not public, but anyone with link can watch)
5. Add title: "AidPulse Demo - Stellar Blockchain Aid Distribution"
6. Add description with your GitHub repo link
7. Click "Publish"
8. Copy the video URL

### Update README:
```markdown
## Demo Video

Watch AidPulse in action — from wallet connection to on-chain aid case creation and fund release:

[![AidPulse Demo](https://img.youtube.com/vi/YOUR_VIDEO_ID/maxresdefault.jpg)](https://www.youtube.com/watch?v=YOUR_VIDEO_ID)

**🎬 Click to watch the full demo on YouTube**

> **Video walkthrough includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
```

**Pros:**
- ✅ Professional
- ✅ Auto-generates thumbnail
- ✅ No file size limit
- ✅ Embeds nicely in GitHub
- ✅ Analytics tracking

---

## 📦 Option 2: Google Drive

### Steps:
1. Go to [Google Drive](https://drive.google.com)
2. Click "New" → "File upload"
3. Select `vedio/demo.mp4`
4. Right-click uploaded file → "Share"
5. Change to "Anyone with the link can view"
6. Click "Copy link"

### Update README:
```markdown
## Demo Video

<div align="center">

### 🎥 Full Application Walkthrough

[**▶️ Watch Demo Video on Google Drive**](YOUR_GOOGLE_DRIVE_LINK)

*Click the link above to watch the full demo (opens in new tab)*

</div>

> **🎬 Video demonstration includes:**
> - ✅ Connecting Freighter wallet to Stellar Testnet
> - ✅ Checking XLM balance via Horizon API
> - ✅ Creating an aid case on-chain
> - ✅ Funding the case with donors
> - ✅ Releasing funds to beneficiaries
> - ✅ Real-time event streaming in action
```

**Pros:**
- ✅ Quick and easy
- ✅ No special accounts needed
- ✅ Works immediately

**Cons:**
- ❌ No embed preview
- ❌ Less professional looking

---

## 🌐 Option 3: Loom (Best for Quick Demos)

### Steps:
1. Go to [Loom](https://www.loom.com) (free account)
2. Download Loom desktop app (optional) or use web
3. Record or upload your video
4. Get shareable link
5. Copy embed code

### Update README:
```markdown
## Demo Video

<div align="center">

<a href="YOUR_LOOM_LINK" target="_blank">
  <img src="https://cdn.loom.com/sessions/thumbnails/YOUR_VIDEO_ID-with-play.gif" alt="Demo Video" width="800">
</a>

**🎬 Click to watch the full demo**

</div>
```

**Pros:**
- ✅ Auto-generates GIF preview
- ✅ Professional interface
- ✅ Easy sharing

---

## 🔧 Option 4: Compress Video (Keep on GitHub)

If you want to keep video in GitHub repository:

### Steps:
1. Install FFmpeg:
   ```powershell
   # Option 1: Chocolatey
   choco install ffmpeg
   
   # Option 2: Download from https://ffmpeg.org/download.html
   ```

2. Run compression script:
   ```powershell
   .\compress-video.ps1
   ```

3. This will compress `demo.mp4` to under 25 MB

### Manual Compression:
```powershell
# Compress to ~20MB (adjust -crf for quality: lower = better quality)
ffmpeg -i vedio/demo.mp4 -vcodec libx264 -crf 28 -preset medium -vf "scale=1280:-2" -b:a 128k vedio/demo-compressed.mp4

# Check new size
(Get-Item vedio/demo-compressed.mp4).Length / 1MB
```

**Pros:**
- ✅ Video stays in repository
- ✅ No external dependencies

**Cons:**
- ❌ Requires FFmpeg
- ❌ Lower video quality
- ❌ Takes up repo space

---

## 🚀 Option 5: Git LFS (GitHub Large File Storage)

GitHub's official solution for large files:

### Steps:
1. Install Git LFS:
   ```powershell
   choco install git-lfs
   # Or download from: https://git-lfs.github.com/
   ```

2. Run setup script:
   ```powershell
   .\setup-git-lfs.ps1
   ```

3. Push normally:
   ```powershell
   git push steller3 main
   ```

**Pros:**
- ✅ Official GitHub solution
- ✅ No quality loss
- ✅ Easy to use after setup

**Cons:**
- ❌ Requires Git LFS installation
- ❌ 1 GB free storage limit per repo
- ❌ 1 GB free bandwidth per month

---

## 📊 Comparison Table

| Method | Setup Time | Quality | Professional | Cost |
|--------|------------|---------|--------------|------|
| **YouTube** | 5 min | High | ⭐⭐⭐⭐⭐ | Free |
| **Google Drive** | 2 min | High | ⭐⭐⭐ | Free |
| **Loom** | 5 min | High | ⭐⭐⭐⭐ | Free |
| **Compress** | 10 min | Medium | ⭐⭐⭐ | Free |
| **Git LFS** | 15 min | High | ⭐⭐⭐⭐ | Free (limits) |

---

## 🎯 Recommended Approach

**For your project, I recommend YouTube because:**
1. ✅ Most professional for GitHub projects
2. ✅ Auto-generates nice thumbnails
3. ✅ Easy embed in README
4. ✅ No file size limits
5. ✅ Works everywhere

### Quick YouTube Upload:
1. Upload to YouTube (Unlisted)
2. Copy video URL
3. Update README with the script I'll provide
4. Done!

---

## 💡 Need Help Choosing?

- **Want professional look?** → YouTube
- **Want quick & easy?** → Google Drive
- **Want auto-generated GIF?** → Loom
- **Want file in repo?** → Compress or Git LFS

---

**Ready to proceed? Choose your method and I'll help you update the README!**
