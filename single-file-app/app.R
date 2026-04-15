# ---- load pkgs ----
library(shiny)
library(palmerpenguins)
library(DT)
library(bslib)

# ---- user interface ----
ui <- fluidPage(
  
  theme = bs_theme(bg = "lightpink",
                   fg = "blue",
                   primary = "orange",
                   base_font = font_google("Pacifico")),
  
  # app title ----
  tags$h1("My App Title"),
  
  # app subtitle ----
  h2(strong("Exploring Antartic Penguin Data")),
  
  # body mass slider input ----
  sliderInput(inputId = "body_mass_input",
              label = "Select a range of body masses(g): ",
              min = 2700, max = 6300, value = c(3000, 4000)),

  # body mass plot output ----
  plotOutput(outputId = "body_mass_scatterplot_output"),
  
  # years input ----
  checkboxGroupInput(inputId = "penguins_year_input",
                     label = "Selected Year(s):",
                     choices = unique(penguins$year), 
                     selected = c(2007, 2008)),
  # DT output ----
  DT::dataTableOutput(outputId = "penguins_year_output"))

# ---- server ----
server <- function(input, output) {
  
  # filter body mass ----
  body_mass_df <- reactive({
    
    penguins %>% 
      filter(body_mass_g %in% 
               c(input$body_mass_input[1]:input$body_mass_input[2]))
    
  })
  
  output$body_mass_scatterplot_output <- renderPlot({
    
    # code to generate plot here
    ggplot(na.omit(body_mass_df()), 
           aes(x = flipper_length_mm, y = bill_length_mm, 
               color = species, shape = species)) +
      geom_point() +
      scale_color_manual(values = c("Adelie" = "darkorange", 
                                    "Chinstrap" = "purple", 
                                    "Gentoo" = "cyan4")) +
      scale_shape_manual(values = c("Adelie" = 19, 
                                    "Chinstrap" = 17, 
                                    "Gentoo" = 15)) +
      labs(x = "Flipper length (mm)", y = "Bill length (mm)", 
           color = "Penguin species", shape = "Penguin species") +
      guides(color = guide_legend(position = "inside"),
             size = guide_legend(position = "inside")) +
      theme_minimal() +
      theme(legend.position.inside = c(0.85, 0.2), 
            legend.background = element_rect(color = "white"))
    
    })
  
  # render the DT::datatable ----
  years_df <- reactive({
    
    penguins %>% 
      filter(year %in% c(input$penguins_year_input[1], 
                       input$penguins_year_input[2],
                       input$penguins_year_input[3]))
    
  })

  # render the DT::datatable ----
  output$penguins_year_output <- DT::renderDataTable({
    
    DT::datatable(years_df())
    
  })
  
  # output$penguins_year_output <- DT::renderDT({penguins}) # this works too!
    
}

# ---- combine ui & server into an app ----
shinyApp(ui = ui, server = server)