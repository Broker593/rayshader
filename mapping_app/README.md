# 🗺️ Rayshader Mapping App

Create beautiful 3D maps of **any location on Earth** using real elevation data.

## 🌟 What This Does

This Shiny app lets you:
- **Map any location** - Grand Canyon, Mount Everest, your hometown, anywhere!
- **Real elevation data** - Downloads actual terrain data from global datasets
- **Interactive 3D** - Rotate, zoom, and explore in real-time
- **Customizable** - Choose colors, shadows, water, and camera angles
- **Export** - Download high-quality 2D and 3D images

## 🚀 Quick Start

### Install Required Packages

```r
install.packages(c("shiny", "rayshader", "raster", "elevatr", "sf", "rgl"))
```

### Run the App

```r
# Option 1: From R
setwd("mapping_app")
shiny::runApp()

# Option 2: From RStudio
# Open app.R and click "Run App"
```

## 📍 How to Use

### 1. Choose a Location

**Preset Locations:**
- Grand Canyon, USA
- Mount Everest, Nepal
- Yosemite National Park
- Zion National Park
- Crater Lake, Oregon
- Monterey Bay, California

**Or Custom Coordinates:**
1. Set dropdown to "Custom"
2. Enter latitude and longitude
3. Set area size (1-50 km)

**Finding Coordinates:**
- Go to Google Maps
- Right-click on any location
- Click the coordinates to copy
- Paste into the app

### 2. Customize the Map

**Color Palette:**
- **Imhof 1-4**: Classic cartographic styles (recommended!)
- **Desert**: Warm, sandy colors
- **Black & White**: Monochrome elevation
- **Unicorn**: Rainbow colors

**Vertical Exaggeration (Z-scale):**
- **Low (1-5)**: Realistic for mountains (Himalayas, Rockies)
- **Medium (10-20)**: Good for hills and valleys
- **High (30-50)**: Dramatic effect for flat areas (Great Plains, coastlines)

**Water Layer:**
- Automatically detects lakes, rivers, and oceans
- Colors them blue with transparency
- Great for coastal areas and lake regions

**Shadows:**
- Lower values: Lighter, less dramatic
- Higher values: Darker, more depth perception
- 0.5 is usually perfect

### 3. Set Camera Angle

- **Theta (0-360°)**: Rotate around the terrain
- **Phi (10-90°)**:
  - Low (10-30°): Dramatic side view
  - Medium (30-60°): Oblique view (best for most maps)
  - High (60-90°): Bird's eye view
- **Zoom (0.3-1.0)**: How close the camera is

### 4. Generate & Export

1. Click **"Generate Map"**
2. Wait 10-30 seconds (downloads elevation data)
3. Map appears in 3D View tab
4. Use mouse to rotate and explore
5. Download 2D or 3D snapshots

## 🎨 Example Locations to Try

| Location | Lat | Lon | Size (km) | Why It's Cool |
|----------|-----|-----|-----------|---------------|
| Grand Canyon | 36.1069 | -112.1129 | 15 | Dramatic layered canyon |
| Mount Everest | 27.9881 | 86.9250 | 10 | Tallest peak, incredible relief |
| Half Dome, Yosemite | 37.7459 | -119.5332 | 5 | Iconic granite formation |
| Crater Lake | 42.9446 | -122.1090 | 8 | Volcanic crater with lake |
| Mount St. Helens | 46.1914 | -122.1956 | 15 | Volcanic blast crater |
| Hawaii Volcanoes | 19.4194 | -155.2885 | 20 | Active lava flows |
| Zion Canyon | 37.2982 | -113.0263 | 10 | Deep red rock canyon |
| New York City | 40.7128 | -74.0060 | 15 | Urban topography |
| Swiss Alps | 46.5500 | 7.9833 | 20 | Classic Alpine peaks |
| Fjords of Norway | 61.0000 | 7.0000 | 30 | Deep glacial valleys |

## 🎯 Tips for Best Results

### Choosing Area Size
- **Small (1-5 km)**: Detail of specific features (waterfalls, peaks)
- **Medium (5-15 km)**: Good balance for valleys and ranges
- **Large (20-50 km)**: Regional overview, slower to load

### Vertical Exaggeration by Terrain
- **Mountains (Rockies, Alps)**: 2-10 (already dramatic)
- **Hills (Appalachians)**: 10-20 (enhance features)
- **Plains/Deserts**: 30-50 (make subtle features visible)
- **Coastlines**: 20-30 (show beach slopes)

### Color Palette Suggestions
- **Topographic maps**: Imhof 1 or 2
- **Artistic prints**: Imhof 3, Desert, or Unicorn
- **Professional presentations**: Imhof 1 or BW
- **Underwater features**: Imhof 4 (good for bays/lakes)

### Camera Angles
- **Showcasing depth**: Theta 45°, Phi 25°
- **Overview maps**: Theta 0°, Phi 70°
- **Dramatic landscapes**: Theta 135°, Phi 20°
- **Valley views**: Align Theta with valley direction, Phi 30°

## 🌐 Deploy to Cloud

See the `deploy_instructions.md` file in the `rayshader_app` folder for:
- shinyapps.io deployment (free, easiest)
- Hugging Face Spaces
- Self-hosted options

## ⚙️ Technical Details

**Data Sources:**
- Elevation: AWS Terrain Tiles (global coverage)
- Resolution: Automatically selected (higher res for smaller areas)
- Format: GeoTIFF rasters converted to matrices

**Algorithms:**
- **Hillshading**: Sphere mapping with directional lighting
- **Shadows**: Ray-traced global illumination
- **Water detection**: Flood-fill algorithm
- **Rendering**: WebGL via rgl package

**Performance:**
- Area size: Smaller = faster
- Resolution: Auto-scaled based on zoom
- Typical generation time: 10-30 seconds
- 3D rendering: Real-time after initial load

## 🐛 Troubleshooting

**"Error downloading elevation data":**
- Check internet connection
- Try smaller area size
- Verify coordinates are valid
- Some remote ocean areas may have no data

**App is slow:**
- Reduce area size
- Lower vertical exaggeration
- Try a different location (high mountains process faster than oceans)

**Water not showing:**
- Increase area size (needs enough pixels to detect)
- Try coastal or lake regions
- Check that "Add Water Layer" is enabled

**3D view is black:**
- Make sure WebGL is supported in your browser
- Try refreshing the page
- Update rgl package: `install.packages("rgl")`

## 📚 Learn More

- **Rayshader website**: https://www.rayshader.com
- **Tutorial**: https://www.rayshader.com/articles/rayshader.html
- **Gallery**: https://www.rayshader.com/gallery
- **Tyler's Twitter**: Lots of amazing examples @tylermorganwall

## 🎓 Educational Uses

Great for:
- **Geography**: Teaching topography and landforms
- **Geology**: Visualizing tectonic features
- **Environmental Science**: Watershed analysis
- **Cartography**: Modern map-making techniques
- **Data Visualization**: 3D data representation
- **GIS**: Spatial data analysis

## 🖼️ Creating Publication-Quality Maps

For highest quality:
1. Generate map in the app
2. Use the R console to run:
```r
render_highquality(
  filename = "my_map.png",
  samples = 500,
  width = 4000,
  height = 4000
)
```

This creates ultra-high resolution raytraced images (takes 5-30 minutes).

## 📄 License

Uses rayshader (GPL-3), elevatr (MIT), and other open-source R packages.
Elevation data from AWS Terrain Tiles (public domain).

## 🙏 Credits

- **rayshader**: Tyler Morgan-Wall
- **elevatr**: Jeffrey Hollister
- **Eduard Imhof**: Cartographic color theory
- **AWS**: Terrain Tiles elevation data
