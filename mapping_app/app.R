# Rayshader Mapping App
# Create beautiful 3D maps of any location on Earth

library(shiny)
library(rayshader)
library(raster)
library(elevatr)
library(sf)
library(rgl)

# UI
ui <- fluidPage(
  titlePanel("🗺️ Rayshader Mapping App"),

  sidebarLayout(
    sidebarPanel(
      width = 3,

      h4("📍 Location"),
      helpText("Enter coordinates or use the built-in examples"),

      selectInput("preset", "Quick Select:",
                  choices = c("Custom" = "custom",
                            "Grand Canyon, USA" = "grand_canyon",
                            "Mount Everest, Nepal" = "everest",
                            "Yosemite, USA" = "yosemite",
                            "Zion National Park, USA" = "zion",
                            "Crater Lake, USA" = "crater_lake",
                            "Monterey Bay, CA" = "monterey")),

      conditionalPanel(
        condition = "input.preset == 'custom'",
        numericInput("lat", "Latitude:", value = 36.1069, min = -90, max = 90, step = 0.0001),
        numericInput("lon", "Longitude:", value = -112.1129, min = -180, max = 180, step = 0.0001),
        numericInput("zoom_level", "Area Size (km):", value = 10, min = 1, max = 50, step = 1)
      ),

      hr(),

      h4("🎨 Rendering Options"),
      selectInput("texture_style", "Color Palette:",
                  choices = c("Imhof 1" = "imhof1",
                            "Imhof 2" = "imhof2",
                            "Imhof 3" = "imhof3",
                            "Imhof 4" = "imhof4",
                            "Desert" = "desert",
                            "Black & White" = "bw",
                            "Unicorn" = "unicorn")),

      sliderInput("zscale", "Vertical Exaggeration:",
                  min = 1, max = 50, value = 10, step = 1),

      checkboxInput("show_water", "Add Water Layer", value = TRUE),

      sliderInput("shadow_intensity", "Shadow Darkness:",
                  min = 0, max = 1, value = 0.5, step = 0.1),

      hr(),

      h4("📷 Camera"),
      sliderInput("theta", "Rotation (Theta):",
                  min = 0, max = 360, value = 45, step = 5),
      sliderInput("phi", "Angle (Phi):",
                  min = 10, max = 90, value = 30, step = 5),
      sliderInput("zoom", "Zoom:",
                  min = 0.3, max = 1, value = 0.7, step = 0.05),

      hr(),

      actionButton("generate", "🗺️ Generate Map",
                   class = "btn-primary btn-lg btn-block"),

      br(), br(),

      downloadButton("download_2d", "Download 2D Map"),
      downloadButton("download_3d", "Save 3D Snapshot"),

      br(), br(),

      helpText("Tip: Start with a preset location, then customize the settings!")
    ),

    mainPanel(
      width = 9,

      tabsetPanel(
        tabPanel("3D View",
                 br(),
                 uiOutput("status_message"),
                 rglwidgetOutput("map_3d", width = "100%", height = "600px")
        ),

        tabPanel("2D Map",
                 br(),
                 plotOutput("map_2d", width = "100%", height = "600px")
        ),

        tabPanel("Instructions",
                 br(),
                 h3("How to Use This App"),

                 h4("1️⃣ Choose a Location"),
                 tags$ul(
                   tags$li(strong("Quick Select:"), "Choose from famous locations"),
                   tags$li(strong("Custom:"), "Enter any latitude/longitude on Earth"),
                   tags$li(strong("Area Size:"), "Controls how large an area to map (1-50 km)")
                 ),

                 h4("2️⃣ Customize the Look"),
                 tags$ul(
                   tags$li(strong("Color Palette:"), "Choose artistic style (Imhof palettes are cartographic)"),
                   tags$li(strong("Vertical Exaggeration:"), "Make mountains more dramatic (higher = steeper)"),
                   tags$li(strong("Water Layer:"), "Automatically detect and color water bodies"),
                   tags$li(strong("Shadow Darkness:"), "Adjust lighting and depth perception")
                 ),

                 h4("3️⃣ Set Camera Angle"),
                 tags$ul(
                   tags$li(strong("Rotation:"), "Rotate the view 360° around the terrain"),
                   tags$li(strong("Angle:"), "Viewing elevation (low = side view, high = top-down)"),
                   tags$li(strong("Zoom:"), "How close the camera is")
                 ),

                 h4("4️⃣ Generate!"),
                 p("Click", strong("'Generate Map'"), "and wait 10-30 seconds for your map to render."),

                 h4("💡 Tips"),
                 tags$ul(
                   tags$li("Start with a preset location to see how it works"),
                   tags$li("Smaller area sizes (5-10 km) load faster"),
                   tags$li("Try different palettes - Imhof 1 is classic topographic"),
                   tags$li("Increase vertical exaggeration for flat areas"),
                   tags$li("Decrease it for already-mountainous regions"),
                   tags$li("Use your mouse to rotate the 3D view in real-time!")
                 ),

                 h4("🌍 Finding Coordinates"),
                 p("To map any location:"),
                 tags$ol(
                   tags$li("Go to Google Maps"),
                   tags$li("Right-click on the location"),
                   tags$li("Click the coordinates to copy them"),
                   tags$li("Paste into this app (latitude, then longitude)")
                 ),

                 h4("📥 Exporting"),
                 tags$ul(
                   tags$li(strong("Download 2D Map:"), "High-quality PNG image"),
                   tags$li(strong("Save 3D Snapshot:"), "Current 3D view as PNG")
                 ),

                 br()
        ),

        tabPanel("About",
                 br(),
                 h3("About Rayshader Mapping"),

                 p("This app uses the", strong("rayshader"), "R package to create stunning
                   3D visualizations of elevation data from anywhere on Earth."),

                 h4("Data Sources"),
                 tags$ul(
                   tags$li(strong("Elevation Data:"), "AWS Terrain Tiles via elevatr package"),
                   tags$li(strong("Resolution:"), "Automatically selected based on area size"),
                   tags$li(strong("Coverage:"), "Global (entire Earth)")
                 ),

                 h4("How It Works"),
                 tags$ol(
                   tags$li("Downloads elevation data for your chosen location"),
                   tags$li("Converts elevation to a 3D-ready matrix"),
                   tags$li("Applies hillshading using ray-tracing algorithms"),
                   tags$li("Colors terrain based on elevation and selected palette"),
                   tags$li("Adds water detection and shadows"),
                   tags$li("Renders in interactive 3D using WebGL")
                 ),

                 h4("Credits"),
                 tags$ul(
                   tags$li(a("rayshader package", href = "https://www.rayshader.com", target = "_blank"),
                          "by Tyler Morgan-Wall"),
                   tags$li(a("elevatr package", href = "https://github.com/jhollist/elevatr", target = "_blank"),
                          "for elevation data"),
                   tags$li("Color palettes based on Eduard Imhof's cartographic principles")
                 ),

                 br()
        )
      )
    )
  )
)

# Server
server <- function(input, output, session) {

  # Reactive values to store data
  rv <- reactiveValues(
    elevation_data = NULL,
    hillshade = NULL,
    current_lat = NULL,
    current_lon = NULL,
    current_zoom = NULL
  )

  # Update lat/lon when preset changes
  observeEvent(input$preset, {
    coords <- switch(input$preset,
                    "grand_canyon" = list(lat = 36.1069, lon = -112.1129, zoom = 15),
                    "everest" = list(lat = 27.9881, lon = 86.9250, zoom = 10),
                    "yosemite" = list(lat = 37.7459, lon = -119.5332, zoom = 12),
                    "zion" = list(lat = 37.2982, lon = -113.0263, zoom = 10),
                    "crater_lake" = list(lat = 42.9446, lon = -122.1090, zoom = 8),
                    "monterey" = list(lat = 36.6002, lon = -121.8947, zoom = 15),
                    "custom" = NULL)

    if (!is.null(coords)) {
      updateNumericInput(session, "lat", value = coords$lat)
      updateNumericInput(session, "lon", value = coords$lon)
      updateNumericInput(session, "zoom_level", value = coords$zoom)
    }
  })

  # Generate map
  observeEvent(input$generate, {

    # Get coordinates
    lat <- input$lat
    lon <- input$lon
    zoom_km <- input$zoom_level

    # Show progress
    output$status_message <- renderUI({
      div(class = "alert alert-info",
          "⏳ Downloading elevation data... This may take 10-30 seconds...")
    })

    tryCatch({
      # Define bounding box (approximate)
      delta <- zoom_km / 111  # rough conversion km to degrees

      # Create a polygon for the bounding box
      bbox_matrix <- matrix(c(
        lon - delta, lat - delta,
        lon + delta, lat - delta,
        lon + delta, lat + delta,
        lon - delta, lat + delta,
        lon - delta, lat - delta
      ), ncol = 2, byrow = TRUE)

      # Convert to sf polygon
      bbox_polygon <- st_polygon(list(bbox_matrix))
      bbox_sf <- st_sfc(bbox_polygon, crs = 4326)
      bbox_sf <- st_sf(geometry = bbox_sf)

      # Get elevation data
      elev <- get_elev_raster(bbox_sf, z = 10, src = "aws")
      elev_matrix <- raster_to_matrix(elev)

      # Store elevation data
      rv$elevation_data <- elev_matrix
      rv$current_lat <- lat
      rv$current_lon <- lon
      rv$current_zoom <- zoom_km

      # Generate hillshade
      hillshade <- elev_matrix %>%
        sphere_shade(texture = input$texture_style) %>%
        add_shadow(ray_shade(elev_matrix, zscale = input$zscale),
                  max_darken = input$shadow_intensity)

      # Add water if enabled
      if (input$show_water) {
        water_map <- detect_water(elev_matrix, min_area = 100)
        if (any(water_map)) {
          hillshade <- hillshade %>%
            add_water(water_map, color = "lightblue")
        }
      }

      rv$hillshade <- hillshade

      # Clear status message
      output$status_message <- renderUI({
        div(class = "alert alert-success",
            "✅ Map generated! Use your mouse to rotate the 3D view.")
      })

    }, error = function(e) {
      output$status_message <- renderUI({
        div(class = "alert alert-danger",
            paste("❌ Error:", e$message,
                  "Try a different location or smaller area size."))
      })
    })
  })

  # Render 3D map
  output$map_3d <- renderRglwidget({
    req(rv$hillshade, rv$elevation_data)

    # Close any existing rgl windows
    try(rgl.close(), silent = TRUE)

    # Create 3D plot
    rv$hillshade %>%
      plot_3d(rv$elevation_data,
              zscale = input$zscale,
              theta = input$theta,
              phi = input$phi,
              zoom = input$zoom,
              fov = 60,
              windowsize = c(1200, 800),
              water = input$show_water,
              wateralpha = 0.6,
              watercolor = "lightblue")

    rglwidget()
  })

  # Update 3D view when camera changes
  observe({
    req(rv$hillshade)
    input$theta
    input$phi
    input$zoom

    render_camera(theta = input$theta,
                 phi = input$phi,
                 zoom = input$zoom)
  })

  # Render 2D map
  output$map_2d <- renderPlot({
    req(rv$hillshade)
    plot_map(rv$hillshade)
  })

  # Download 2D map
  output$download_2d <- downloadHandler(
    filename = function() {
      paste0("rayshader_map_",
             rv$current_lat, "_", rv$current_lon, "_",
             format(Sys.time(), "%Y%m%d_%H%M%S"), ".png")
    },
    content = function(file) {
      req(rv$hillshade)
      save_png(rv$hillshade, file)
    }
  )

  # Download 3D snapshot
  output$download_3d <- downloadHandler(
    filename = function() {
      paste0("rayshader_3d_",
             rv$current_lat, "_", rv$current_lon, "_",
             format(Sys.time(), "%Y%m%d_%H%M%S"), ".png")
    },
    content = function(file) {
      render_snapshot(filename = file)
    }
  )
}

# Run the app
shinyApp(ui = ui, server = server)
