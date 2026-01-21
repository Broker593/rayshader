# Rayshader Interactive 3D Map Explorer

A Shiny web application for exploring 3D terrain visualizations using the rayshader package.

## Overview

This app provides an interactive interface to explore rayshader's powerful 3D visualization capabilities. It uses the built-in Monterey Bay dataset to demonstrate terrain rendering with customizable camera angles, textures, water levels, and shadow effects.

## Features

- **Interactive 3D Visualization**: Real-time 3D terrain rendering using WebGL
- **Camera Controls**: Adjust theta (rotation), phi (elevation), zoom, and field of view
- **Multiple Texture Palettes**: Choose from 7 built-in artistic styles (imhof1-4, desert, bw, unicorn)
- **Water Level Adjustment**: Visualize sea level changes and coastal flooding scenarios
- **Dynamic Shadows**: Control shadow intensity for different lighting effects
- **2D Map View**: Compare 2D hillshade maps alongside 3D visualizations
- **Snapshot Export**: Save high-quality images of your current view

## Installation

### Prerequisites

Make sure you have R installed (version 4.0 or higher recommended).

### Required Packages

```r
install.packages("shiny")
install.packages("rayshader")
install.packages("rgl")
```

### Installing Rayshader

If you haven't installed rayshader yet:

```r
install.packages("rayshader")
```

Or install the development version from GitHub:

```r
# install.packages("devtools")
devtools::install_github("tylermorganwall/rayshader")
```

## Running the App

### Option 1: Run from R

```r
# Navigate to the app directory
setwd("path/to/rayshader_app")

# Run the app
shiny::runApp()
```

### Option 2: Run from RStudio

1. Open `app.R` in RStudio
2. Click the "Run App" button in the top-right corner of the editor

### Option 3: Run from command line

```r
R -e "shiny::runApp('path/to/rayshader_app')"
```

The app will open in your default web browser, typically at `http://127.0.0.1:XXXX`.

## Usage Guide

### Camera Controls

- **Theta**: Horizontal rotation angle (0-360°). Rotate the view around the terrain.
- **Phi**: Vertical viewing angle (0-90°). Change the viewing elevation.
- **Zoom**: Camera zoom level (0.1-1). Closer views at lower values.
- **FOV**: Field of view (0-180°). Higher values create a wider, more fisheye effect.

### Texture & Shading

- **Texture Palette**: Choose from different artistic color schemes
  - `imhof1-4`: Based on Eduard Imhof's cartographic color schemes
  - `desert`: Warm desert tones
  - `bw`: Black and white
  - `unicorn`: Colorful rainbow gradient
- **Z Scale**: Vertical exaggeration (10-100). Higher values make terrain more dramatic.

### Water Settings

- **Show Water**: Toggle water layer on/off
- **Water Level**: Adjust the water elevation (0-50). Useful for exploring sea level rise scenarios.

### Shadow Settings

- **Shadow Intensity**: Control how dark shadows appear (0-1)

### Tips

1. Click **Update 3D View** after changing settings to apply them
2. Use your mouse to interactively rotate and zoom the 3D view
3. Try different combinations of texture and shadow intensity for artistic effects
4. Experiment with Z scale to emphasize different terrain features
5. Use the 2D Map tab to see the underlying hillshade layer
6. Save snapshots of interesting views using the **Save Snapshot** button

## Dataset

The app uses the **Monterey Bay** dataset included with rayshader:
- Elevation matrix: 540 x 540 pixels
- Spatial extent: Monterey Bay, California
- Includes both bathymetric (underwater) and topographic (land) data
- Elevation range: ~-2000m to ~1500m

## Customization

To use your own elevation data, modify the `elev_matrix` variable in `app.R`:

```r
# Replace this line:
elev_matrix <- montereybay

# With your own data:
elev_matrix <- raster::raster("path/to/your/elevation.tif") %>%
  raster_to_matrix()
```

## Performance Notes

- 3D rendering is computationally intensive
- The app works best with elevation matrices smaller than 1000x1000 pixels
- For very large datasets, consider downsampling using `resize_matrix()`
- High-quality rendering (`render_highquality()`) is not included in this basic app due to long processing times

## Learn More

- **Rayshader Website**: https://www.rayshader.com
- **Documentation**: https://www.rayshader.com/reference/index.html
- **GitHub**: https://github.com/tylermorganwall/rayshader
- **Gallery**: https://www.rayshader.com/gallery

## Troubleshooting

### rgl/WebGL Issues

If the 3D view doesn't display:
1. Ensure your browser supports WebGL
2. Try updating the `rgl` package: `install.packages("rgl")`
3. Check for graphics driver updates

### Performance Issues

If the app is slow:
1. Reduce the Z scale value
2. Disable shadows temporarily
3. Try a simpler texture palette
4. Close other browser tabs

## License

This app uses the rayshader package, which is licensed under GPL-3. See the rayshader repository for full license details.

## Credits

- **Rayshader Package**: Created by Tyler Morgan-Wall
- **Monterey Bay Data**: NOAA bathymetric data
