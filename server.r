library(shiny)
library(ggplot2)

data(mtcars)
mpg_model <- lm(mpg ~ cyl + hp + wt, data=mtcars)

shinyServer(function(input, output) {
  predicted_mpg <- reactive({
    predict(mpg_model, newdata =
              data.frame(
                cyl = as.numeric(input$cyl),
                hp = input$hp,
                wt = input$wt))
  })
  output$mpg_prediction <- renderText({
    paste0("Predicted MPG: ", round(predicted_mpg(), 2))
  })
  output$relation_plot <- renderPlot({
    ggplot(mtcars, aes(x=wt, y=mpg, color=factor(cyl))) +
      geom_point(size=3) +
      geom_smooth(method="lm", se=FALSE) +
      geom_point(aes(x=input$wt, y=predicted_mpg()), color="red", size=5) +
      labs(title="MPG vs Weight, by Cylinders",
           x="Weight (1000 lbs)", y="Miles Per Gallon (MPG)", color="Cylinders")
  })
})
