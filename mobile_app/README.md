# 🏔️ 3D Terrain Explorer - Mobile App

A standalone, mobile-friendly 3D terrain visualization app that works directly in your iOS browser. No installation required!

## ✨ Features

- **Touch Controls**: Swipe to rotate, pinch to zoom
- **Real-time 3D**: Powered by Three.js WebGL
- **6 Color Themes**: Terrain, Ocean, Desert, Volcanic, Arctic, Rainbow
- **Procedural Generation**: Creates unique random terrains
- **Adjustable Parameters**: Height, roughness, detail level
- **Wireframe Mode**: Toggle to see the 3D mesh
- **Works Offline**: Single HTML file, no server needed

## 🚀 Use It Now on Your iPhone

### Option 1: GitHub Pages (Recommended)

**Live URL**: `https://broker593.github.io/rayshader/mobile_app/`

1. Open Safari on your iPhone
2. Go to the URL above
3. Tap the Share button
4. Select "Add to Home Screen"
5. Now you have an app icon! 📱

### Option 2: Direct File Access

1. Download `index.html` from this folder
2. Email it to yourself or save to iCloud Drive
3. Open in Safari on your iPhone
4. It works immediately!

## 🎮 How to Use

### Basic Controls
- **Rotate**: Single finger drag/swipe
- **Zoom**: Pinch with two fingers
- **Settings**: Tap the collapsed menu at top

### Settings Panel
- **Color Theme**: Choose from 6 artistic color schemes
- **Height**: Control vertical exaggeration (10-100)
- **Roughness**: Control terrain smoothness (1-10)
- **Detail**: Adjust mesh resolution (64-256)
- **Wireframe**: Toggle to see the 3D mesh structure
- **Generate New**: Create a completely new random terrain

### Tips
1. Start with default settings and generate a few terrains
2. Try "Ocean" or "Volcanic" themes for dramatic effects
3. Increase "Height" for mountainous terrain
4. Lower "Roughness" for smoother hills
5. Use "High Detail" on newer iPhones for best quality
6. Tap "Toggle Wireframe" to see the mesh structure

## 📱 Performance

- **Works best on**: iPhone 8 and newer
- **Recommended detail**:
  - iPhone 8-11: Medium (128×128)
  - iPhone 12+: High (256×256)
- **Battery**: WebGL can drain battery, close when not using

## 🛠️ Technical Details

- **Framework**: Three.js (WebGL)
- **Algorithm**: Diamond-Square for terrain generation
- **Size**: ~10KB single HTML file
- **Requirements**: Modern browser with WebGL support
- **No tracking**: Runs entirely in your browser

## 🌐 Enabling GitHub Pages (For Developers)

To host this yourself:

1. Go to your GitHub repository
2. Settings → Pages
3. Source: Deploy from branch
4. Branch: `claude/rayshader-app-0Exku` → `/mobile_app` folder
5. Save
6. Your app will be live at: `https://yourusername.github.io/rayshader/mobile_app/`

## 🔧 Customization

The app is a single HTML file (`index.html`), so you can easily customize:

- **Color schemes**: Edit the `colorSchemes` object
- **Default settings**: Change initial values
- **Terrain size**: Modify the PlaneGeometry size
- **Camera position**: Adjust camera.position.set()

## 🆚 Comparison: Mobile App vs R Shiny App

| Feature | Mobile App | R Shiny App |
|---------|-----------|-------------|
| **Platform** | Any device with browser | Requires R or shinyapps.io |
| **Installation** | None | R packages needed |
| **Data** | Procedural generation | Real elevation data |
| **Performance** | Fast, runs locally | Depends on server |
| **Offline** | ✅ Works offline | ❌ Needs internet |
| **Quality** | Good for exploration | Publication-quality |
| **Customization** | Limited to built-in options | Full rayshader capabilities |

## 🎯 Best For

- Quick terrain visualization on mobile
- Teaching 3D concepts
- Exploring terrain generation algorithms
- Offline demos
- Adding to presentations (works in mobile browsers)

## 📸 Add to Home Screen

On iOS:
1. Open the app in Safari
2. Tap Share button (box with arrow)
3. Scroll down and tap "Add to Home Screen"
4. Name it "Terrain 3D" or whatever you like
5. Tap "Add"

Now it appears as an app icon on your home screen!

## 🐛 Troubleshooting

**Black screen or not loading:**
- Make sure you're using Safari or Chrome
- Check that JavaScript is enabled
- Try reloading the page

**Slow performance:**
- Reduce detail level to "Low (64×64)"
- Close other browser tabs
- Restart your browser

**Touch controls not working:**
- Make sure you're not in desktop mode
- Try refreshing the page
- Check for iOS updates

## 📄 License

Uses Three.js (MIT License). Free to use and modify.

## 🙏 Credits

- Inspired by rayshader package by Tyler Morgan-Wall
- Built with Three.js
- Diamond-Square algorithm for terrain generation
