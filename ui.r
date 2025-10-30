library(shiny)

shinyUI(fluidPage(
  titlePanel("Car MPG Prediction App"),
  sidebarLayout(
    sidebarPanel(
      helpText("Predict the MPG of your car!"),
      selectInput("cyl", "Cylinders:", choices = unique(mtcars$cyl)),
      sliderInput("hp", "Horsepower:", min = min(mtcars$hp),
                  max = max(mtcars$hp), value = median(mtcars$hp)),
      sliderInput("wt", "Weight (1000 lbs):",
                  min = min(mtcars$wt), max = max(mtcars$wt), value = median(mtcars$wt)),
      helpText("Adjust the sliders and dropdown to see how predicted MPG changes.")
    ),
    mainPanel(
      h3(textOutput("mpg_prediction")),
      plotOutput("relation_plot"),
      br(),
      h4("How To Use"),
      p("1. Select the number of cylinders that matches your car."),
      p("2. Set the horsepower and weight using the sliders."),
      p("3. The app will display a prediction of your car's MPG. The red dot on the plot shows your input."),
      p("Tip: Try different combinations to see how each parameter affects MPG.")
    )
  )
))
