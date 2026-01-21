# Rayshader Interactive 3D Map Explorer
# A Shiny app for exploring 3D terrain visualizations

library(shiny)
library(rayshader)
library(rgl)

# UI
ui <- fluidPage(
  titlePanel("Rayshader Interactive 3D Map Explorer"),

  sidebarLayout(
    sidebarPanel(
      width = 3,

      h4("Camera Controls"),
      sliderInput("theta", "Theta (rotation):",
                  min = 0, max = 360, value = 45, step = 5),
      sliderInput("phi", "Phi (elevation):",
                  min = 0, max = 90, value = 30, step = 5),
      sliderInput("zoom", "Zoom:",
                  min = 0.1, max = 1, value = 0.6, step = 0.05),
      sliderInput("fov", "Field of View:",
                  min = 0, max = 180, value = 60, step = 5),

      hr(),

      h4("Texture & Shading"),
      selectInput("texture", "Texture Palette:",
                  choices = c("imhof1", "imhof2", "imhof3", "imhof4",
                            "desert", "bw", "unicorn"),
                  selected = "imhof1"),
      sliderInput("zscale", "Z Scale (vertical exaggeration):",
                  min = 10, max = 100, value = 50, step = 5),

      hr(),

      h4("Water Settings"),
      checkboxInput("show_water", "Show Water", value = TRUE),
      sliderInput("water_level", "Water Level:",
                  min = 0, max = 50, value = 0, step = 1),

      hr(),

      h4("Shadow Settings"),
      sliderInput("shadow_intensity", "Shadow Intensity:",
                  min = 0, max = 1, value = 0.5, step = 0.1),

      hr(),

      actionButton("update_3d", "Update 3D View",
                   class = "btn-primary btn-lg btn-block"),

      hr(),

      actionButton("snapshot", "Save Snapshot",
                   class = "btn-success btn-block"),

      br(),

      helpText("Use your mouse to rotate and zoom the 3D view in real-time.")
    ),

    mainPanel(
      width = 9,

      tabsetPanel(
        tabPanel("3D View",
                 br(),
                 rglwidgetOutput("plot3d", width = "100%", height = "600px")
        ),

        tabPanel("2D Map",
                 br(),
                 plotOutput("plot2d", width = "100%", height = "600px")
        ),

        tabPanel("About",
                 br(),
                 h3("About Rayshader"),
                 p("Rayshader is an open source R package for producing 2D and 3D hillshaded maps of elevation matrices using a combination of raytracing, spherical texture mapping, overlays, and ambient occlusion."),

                 h4("Dataset"),
                 p("This app uses the built-in Monterey Bay dataset, which includes both bathymetric (underwater) and topographic (land) elevation data."),

                 h4("Controls"),
                 tags$ul(
                   tags$li(strong("Theta:"), " Horizontal rotation angle (0-360 degrees)"),
                   tags$li(strong("Phi:"), " Vertical viewing angle (0-90 degrees)"),
                   tags$li(strong("Zoom:"), " Camera zoom level"),
                   tags$li(strong("FOV:"), " Field of view (wider = more fisheye effect)"),
                   tags$li(strong("Z Scale:"), " Vertical exaggeration (higher = more dramatic relief)"),
                   tags$li(strong("Water Level:"), " Adjust sea level height")
                 ),

                 h4("Tips"),
                 tags$ul(
                   tags$li("Click 'Update 3D View' to apply your settings"),
                   tags$li("Use your mouse to interactively rotate the 3D view"),
                   tags$li("Try different texture palettes to see various artistic styles"),
                   tags$li("Adjust the Z scale to emphasize terrain features"),
                   tags$li("The water level shows how coastlines would change with sea level rise")
                 ),

                 h4("Learn More"),
                 p("Visit", a("rayshader.com", href = "https://www.rayshader.com", target = "_blank"),
                   "for documentation, examples, and tutorials."),

                 br()
        )
      )
    )
  )
)

# Server
server <- function(input, output, session) {

  # Load the Monterey Bay elevation data
  elev_matrix <- montereybay

  # Reactive value to store the current hillshade
  hillshade_data <- reactiveVal(NULL)

  # Generate initial hillshade
  observe({
    # Create the base hillshade with selected texture
    texture_fn <- switch(input$texture,
                        "imhof1" = function(x) sphere_shade(x, texture = "imhof1"),
                        "imhof2" = function(x) sphere_shade(x, texture = "imhof2"),
                        "imhof3" = function(x) sphere_shade(x, texture = "imhof3"),
                        "imhof4" = function(x) sphere_shade(x, texture = "imhof4"),
                        "desert" = function(x) sphere_shade(x, texture = "desert"),
                        "bw" = function(x) sphere_shade(x, texture = "bw"),
                        "unicorn" = function(x) sphere_shade(x, texture = "unicorn"),
                        function(x) sphere_shade(x, texture = "imhof1"))

    hillshade <- texture_fn(elev_matrix)

    # Add ray-traced shadows
    hillshade <- hillshade %>%
      add_shadow(ray_shade(elev_matrix, zscale = input$zscale),
                 max_darken = input$shadow_intensity)

    # Add water if enabled
    if (input$show_water) {
      hillshade <- hillshade %>%
        add_water(detect_water(elev_matrix,
                               min_area = 400),
                 color = "lightblue")
    }

    hillshade_data(hillshade)
  })

  # Render 2D map
  output$plot2d <- renderPlot({
    req(hillshade_data())
    plot_map(hillshade_data())
  })

  # Render 3D plot
  output$plot3d <- renderRglwidget({
    req(hillshade_data())

    # Close any existing rgl windows
    try(rgl.close(), silent = TRUE)

    # Create the 3D plot
    hillshade_data() %>%
      plot_3d(elev_matrix,
              zscale = input$zscale,
              theta = input$theta,
              phi = input$phi,
              zoom = input$zoom,
              fov = input$fov,
              windowsize = c(1000, 800),
              water = input$show_water,
              waterdepth = input$water_level,
              wateralpha = 0.5,
              watercolor = "lightblue",
              waterlinecolor = "white",
              waterlinealpha = 0.5)

    rglwidget()
  })

  # Update 3D view when button is clicked
  observeEvent(input$update_3d, {
    req(hillshade_data())

    # Update camera position
    render_camera(theta = input$theta,
                  phi = input$phi,
                  zoom = input$zoom,
                  fov = input$fov)

    # Trigger re-render
    output$plot3d <- renderRglwidget({
      rglwidget()
    })
  })

  # Save snapshot
  observeEvent(input$snapshot, {
    filename <- paste0("rayshader_snapshot_",
                      format(Sys.time(), "%Y%m%d_%H%M%S"),
                      ".png")

    tryCatch({
      render_snapshot(filename = filename)
      showNotification(paste("Snapshot saved as", filename),
                      type = "message",
                      duration = 5)
    }, error = function(e) {
      showNotification(paste("Error saving snapshot:", e$message),
                      type = "error",
                      duration = 5)
    })
  })
}

# Run the app
shinyApp(ui = ui, server = server)
