# ---- server ----
server <- function(input, output) {
  
  # filter trout data ----
  trout_filtered_df <- reactive({
    
    clean_trout %>% 
      filter(channel_type %in% c(input$channel_type_input)) %>% 
      filter(section %in% c(input$section_iput))
    
  })
  
  output$trout_scatterplot_output <- renderPlot({
    
    # plot trout data ----
    ggplot(trout_filtered_df(), aes(x = length_mm, y = weight_g, 
                                    color = channel_type, shape = channel_type)) +
      geom_point(alpha = 0.7, size = 5) +
      scale_color_manual(values = c("cascade" = "#2E2585", 
                                    "riffle" = "#337538", 
                                    "isolated pool" = "#DCCD7D", 
                                    "pool" = "#5DA899", 
                                    "rapid" = "#C16A77", 
                                    "step (small falls)" = "#9F4A96", 
                                    "side channel" = "#94CBEC")) +
      scale_shape_manual(values = c("cascade" = 15, 
                                    "riffle" = 17, 
                                    "isolated pool" = 19, 
                                    "pool" = 18, 
                                    "rapid" = 8, 
                                    "step (small falls)" = 23, 
                                    "side channel" = 25)) +
      labs(x = "Trout Length (mm)", 
           y = "Trout Weight (g)", 
           color = "Channel Type", 
           shape = "Channel Type") +
      myCustomTheme()
    
  })
  
  # render fliiper length histogram ----
  island_df <- reactive({
    
    penguins %>% 
      filter(island %in% c(input$island_input))
    
  })
  
  # render the flipper length histogram ----
  output$flipper_length_histogram_output <- renderPlot({
    
    ggplot(na.omit(island_df()), aes(x = flipper_length_mm, fill = species)) +
      geom_histogram(alpha = 0.6, position = "identity", 
                     bins = input$bin_num_input) +
      scale_fill_manual(values = c("Adelie" = "#FEA346", 
                                   "Chinstrap" = "#B251F1", 
                                   "Gentoo" = "#4BA4A4")) +
      labs(x = "Flipper Length (mm)", 
           y = "Frequency",
           fill = "Penguin Species") +
      myCustomTheme()
    
  })

} # END server