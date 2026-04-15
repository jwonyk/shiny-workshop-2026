# load libraries ----
library(fresh)

# create theme ----
create_theme(
  
  # change "light-blue"/"primary" color
  adminlte_color(
    light_blue = "darkblue"),
  
  # dashboardBody styling (includes boxes)
  adminlte_global(
    content_bg = "lightpink"),
  
  # dashboardSidebar styling
  adminlte_sidebar(
    width = "400px", 
    dark_bg = "lightblue",
    dark_hover_bg = "magenta",
    dark_color = "red"),
  
  # generate css file & save to www/
  output_file = here::here("shinydashboard", "www", "dashboard-fresh-theme.css")
  
  )