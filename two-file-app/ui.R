ui <- navbarPage(
  
  theme = "app-fresh-theme.css", 
  
  title = "LTER Animal Data Explorer",
  
  # (Page 1) intro tabPanel ----
  tabPanel(title = "About this App",
           
           # intro text fluidrow ----
           fluidRow(
             
             column(1),
             column(10, includeMarkdown("text/about.md")),
             column(1)
             ), # END text fluidrow
           
           hr(),

           includeMarkdown("text/footer.md")
           
  ), # END (Page 1) intro tabPanel
  
  # (Page 2) data viz tabPanel ----
  tabPanel(title = "Animal Data Explorer",
           
           # tabsetPanel to contain tabs for data viz ----
           tabsetPanel(
             
             # trout tabPanel ----
             tabPanel(title = "Trout",
                      
                      # trout sidebarLayout ----
                      sidebarLayout(
                        
                        # trout sidebarPanel ----
                        sidebarPanel(
                          
                          # channel type pickerInput ----
                          pickerInput(inputId = "channel_type_input",
                                      label = "Select channel type(s):",
                                      choices = unique(clean_trout$channel_type),
                                      selected = c("cascade", "pool"),
                                      multiple = TRUE,
                                      options = pickerOptions(actionsBox = TRUE)
                          ), # END channel type pickerInput
                          
                          # section checkboxGroupButton ----
                          checkboxGroupButtons(inputId = "section_input",
                                               label = "Select a sampling section(s):",
                                               choices = c("clear cut forest",
                                                           "old growth forest"),
                                               selected = c("clear cut forest",
                                                            "old growth forest"),
                                               justified = TRUE,
                                               checkIcon = list(
                                                 yes = icon("check",
                                                            lib = "font-awesome"),
                                                 no = icon("xmark",
                                                           lib = "font-awesome"))
                          ), # End checkboxGroupButton
                          
                        ), # END trout sidebarPanel
                        
                        # trout mainPanel ----
                        mainPanel(
                          
                          plotOutput(outputId = "trout_scatterplot_output") %>% 
                            withSpinner(color = "lightgreen", type = 5, size = 2)
                          
                        ) # END trout mainPanel
                        
                      ) # END trout sidebarLayout
                      
             ), # END trout tabPanel 
             
             # penguin tabPanel ----
             tabPanel(title = "Penguins",
                      
                      # penguin sidebarLayout ----
                      sidebarLayout(
                        
                        # penguin sidebarPanel ----
                        sidebarPanel(
                          
                          # channel type pickerInput ----
                          pickerInput(
                            inputId = "island_input",
                            label = "Select an island:",
                            choices = unique(penguins$island),
                            selected = unique(penguins$island),
                            multiple = TRUE,
                            options = pickerOptions(actionsBox = TRUE)
                          ), # END channel type pickerInput
                          
                          # bin number sliderInput ----
                          sliderInput(inputId = "bin_num_input",
                                      label = "Select number of bins:",
                                      min = 1, max = 1000, value = 25
                                      ) # END penguin sliderInput
                          
                        ), # END penguin sidebarPanel
                        
                        # penguin mainPanel ----
                        mainPanel(
                          
                          plotOutput(outputId = "flipper_length_histogram_output") %>% 
                            withSpinner(color = "lightgreen", type = 5, size = 2)
                          
                        ) # END penguin mainPanel
                        
                      ) # END penguin sidebarLayout
                      
             ) # END penguin tabPanel
             
           ) # END tabsetPanel
           
  ) # END (Page 2) data viz tabPanel
  
) # END navbarPage