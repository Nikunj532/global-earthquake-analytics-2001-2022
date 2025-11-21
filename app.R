library(shiny)

ui <- fluidPage(
  
  # Page Title
  tags$h2("Global Earthquake Analytics Dashboard (Secure Embed)", 
          style="text-align:center; font-weight:600;"),
  
  # Responsive iframe for Power BI Dashboard
  tags$iframe(
    src = "https://app.powerbi.com/reportEmbed?reportId=5a9aeff6-1b41-474c-b267-da3e0440fa83&autoAuth=true",
    style = "width:100%; height:90vh; border:none;"
  )
)

server <- function(input, output) {}

shinyApp(ui, server)
