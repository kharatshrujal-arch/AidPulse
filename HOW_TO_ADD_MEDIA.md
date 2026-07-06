# How to Add Your Screenshots and Video

## 📸 Adding Screenshots

Your README is now set up to display images from the `photo/` folder:
- `photo/UI1.png` - Dashboard interface
- `photo/UI2.png` - Aid case creation
- `photo/UI3.png` - Event stream

### Steps to Add Real Screenshots:

1. **Capture your screenshots** using:
   - Windows: Press `Win + Shift + S` (Snipping Tool)
   - Or use ShareX, Greenshot, etc.

2. **Save them with the exact names**:
   ```
   photo/UI1.png
   photo/UI2.png
   photo/UI3.png
   ```

3. **Replace the empty files** - Just save your images with these names and they'll appear in the README!

### Important:
- The files currently exist but are **0 bytes (empty)**
- You need to replace them with actual screenshot images
- Keep the names exactly as they are: `UI1.png`, `UI2.png`, `UI3.png`

## 🎥 Adding Demo Video

Your README is set up to show video from the `vedio/` folder:
- `vedio/demo.mp4`

### Steps to Add Real Video:

1. **Record your screen** showing the application in action

2. **Save as MP4 format** with name: `demo.mp4`

3. **Place in the vedio folder**:
   ```
   vedio/demo.mp4
   ```

4. **The video will work both**:
   - On GitHub (when you push to repository)
   - Locally (direct download link)

### Important:
- The file currently exists but is **0 bytes (empty)**
- Replace it with your actual demo video
- Keep the name exactly as: `demo.mp4`

## ✅ Quick Checklist

- [ ] Take screenshot of dashboard → Save as `photo/UI1.png`
- [ ] Take screenshot of aid creation → Save as `photo/UI2.png`
- [ ] Take screenshot of event stream → Save as `photo/UI3.png`
- [ ] Record demo video → Save as `vedio/demo.mp4`
- [ ] Check file sizes are > 0 (not empty)
- [ ] Open README.md to verify images display

## 🔍 Verify Files

Run this command to check your files:

```powershell
# Check if files exist and have content
Get-Item photo\*.png, vedio\*.mp4 | Select-Object Name, Length

# You should see file sizes > 0 bytes
```

## 📝 Current File Paths in README

The README now uses these paths:
- `<img src="photo/UI1.png" .../>` ✅
- `<img src="photo/UI2.png" .../>` ✅
- `<img src="photo/UI3.png" .../>` ✅
- `[Download demo.mp4](vedio/demo.mp4)` ✅

## 🎨 Screenshot Tips

**What to capture:**
1. **UI1.png** - Main dashboard with wallet connected
2. **UI2.png** - Form to create a new aid case
3. **UI3.png** - Event stream showing transaction history

**Best practices:**
- Use full browser window
- Show realistic demo data (not real wallet addresses)
- Keep resolution at 1920x1080 or higher
- Use PNG format for clear text

## 🎬 Video Recording Tips

**Recommended tools:**
- **Windows**: Xbox Game Bar (Win + G), OBS Studio
- **Online**: Loom, ScreenPal

**What to show:**
1. Open the application
2. Connect Freighter wallet
3. Show XLM balance
4. Create an aid case
5. Fund the case
6. Release funds
7. Show event stream updating

**Settings:**
- Resolution: 1080p minimum
- Format: MP4
- Length: 2-5 minutes
- Include audio narration (optional but helpful)

## 🚨 Troubleshooting

**Images not showing?**
- Check file names match exactly (case-sensitive on some systems)
- Verify files are not empty (> 0 bytes)
- Ensure files are PNG format

**Video not playing?**
- Must be MP4 format
- Check file is not corrupted
- On GitHub, video embeds work after pushing to repository

---

**Need help?** The README is ready and waiting for your actual media files!
