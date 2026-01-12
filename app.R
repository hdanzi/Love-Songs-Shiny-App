#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(dplyr)
library(plotly)
library(ggplot2)


songs <- read.csv("Pudding_Love_songs.csv")
ui <- fluidPage(
  tags$style("
             body{
             background-color:#F1E4F3;}"),
  titlePanel(div("Is the Love Song Dying?", style="color:#AA3377; font-family:Georgia; text-align:left;")),
  fluidRow(
    column(3,
           wellPanel(
             style="background-color:#F1E4F3; border:none; color:#AA3377;",
             h4("Filter"),
             sliderInput("weeks","Weeks in the top 10",0,50,0),
             sliderInput("year","Debut Year",min=1955,max=2024,value=c(1995,2024),sep=""),
             selectInput("category","Song Category",
                         c("All","Serenade","Nota Love Song","Good Riddance","Heartache","It's Complicated","Love Song for the Self",
                           "Pursuit","Sexual Confidence")),
             textInput("artist","Artist Name"),
             textInput("song","Title Contains")
           )),
    column(9,plotlyOutput("plot")),
    column(6,HTML("<div style='font-family:Georgia; color:#AA3377;'><h3><b>Where have all the love songs gone?</b></h3>",
                  "<p>Using data from The Pudding’s “Is the Love Song Dying?”, we can see how love songs have changed over the past several decades, 
                  from 1955 to 2024, and whether they still hold power today. The authors realized that there are different types of love songs, 
                  so they split thousands of songs into seven emotional categories: Heartache, It’s Complicated, Good Riddance, Pursuit, Serenade, 
                  Sexual Confidence, and Love Songs for the Self. We can now see how each different category has performed on the charts over time. 
                  As you can see from the visualization, love songs today tend to stay on the charts longer than they did before. From the 1950s through the 1980s, 
                  most top love songs spent fewer than 20 weeks in the Top 10. Beginning in the 1990s, many songs started staying in the Top 10 for 30-40 weeks, 
                  especially in the 2000s and 2010s. Two categories that stand out as the most dominant in today’s age are Heartache and It’s Complicated. 
                  Songs in these groups chart more frequently but also stay popular longer, reflecting listeners resonating with topics such as uncertainty or breakups more. 
                  For example, “Blinding Lights” by The Weeknd is categorized as Heartache, spent a record of 57 weeks in the Top 10, while Post Malone’s “Circles”, 
                  categorized as It’s Complicated, stayed on the Top 10 charts for 39 weeks. Overall, The Pudding’s findings suggest that the love song is not dying but evolving. 
                  What someone defines as love is different for everyone, and these shifting definitions are shown in the music that becomes popular. 
                  Instead of dying, love songs are simply adapting to match modern relationships and what current listeners are feeling, 
                  which you can ultimately see in the visualization.</p>"))
  )
)

server <- function(input, output) {
  filtered_data<-reactive({
    songs%>%
      filter(weeks>=input$weeks[1]) %>%
      filter(between(year,input$year[1],input$year[2])) %>%
      filter(if(input$category=="All")TRUE
             else category==input$category) %>%
      filter(if(input$artist=="")TRUE
             else grepl(input$artist,artist,ignore.case=TRUE)) %>%
      filter(if(input$song=="")TRUE
             else grepl(input$song,title,ignore.case=TRUE))
  })

  song_palette <- c("#6D214F","#8B0000","#9B59B6","#C2185B","#7D3C98","#D36C9A","#FF69B4","#C71585")
  categories <- c("Good Riddance","Heartache","It's Complicated","Love Song for the Self",
                  "Nota Love Song","Pursuit","Serenade","Sexual Confidence")
  
  observe({
    if (input$category == "All") {
      output$plot <- renderPlotly({
        data <- filtered_data()
        p <- ggplot(data, aes(x=year, y=weeks, fill=category,
                              text = paste(.data[["title"]],
                                           "<br>", .data[["artist"]], "</br>",
                                           .data[["year"]]))) +
          geom_point(aes(size = weeks), )+ #color="grey") +
          labs(title = "Decades of Hits",
               x="Debut Year",
               y="Weeks in Top 10")+
          #https://ggplot2.tidyverse.org/reference/theme.html
          theme(text = element_text(family = "Georgia"),
                plot.title = element_text(family = "Georgia"),
                axis.title = element_text(family = "Georgia"),
                axis.text = element_text(family = "Georgia"),
                legend.title = element_text(family = "Georgia"),
                legend.text = element_text(family = "Georgia"),
                panel.background = element_rect(fill = "#F1E4F3"),
                plot.background = element_rect(fill = "#F1E4F3"),
                legend.background = element_rect(fill = "#F1E4F3"))
          #scale_fill_manual(values=song_palette)
        
        
        ggplotly(p, tooltip = "text")
      })
    }
    else{
      output$plot <- renderPlotly({
        data <- filtered_data()
        p <- ggplot(data, aes(x=year, y=weeks, color=category,
                              text = paste(.data[["title"]],
                                           "<br>", .data[["artist"]], "</br>",
                                           .data[["year"]]))) +
          geom_point(aes(size = weeks)) +
          scale_color_manual(values=song_palette, breaks=categories) +
          labs(title = "Decades of Hits",
               x="Debut Year",
               y="Weeks in Top 10")+
          theme(text = element_text(family = "Georgia"),
                plot.title = element_text(family = "Georgia"),
                axis.title = element_text(family = "Georgia"),
                axis.text = element_text(family = "Georgia"),
                legend.title = element_text(family = "Georgia"),
                legend.text = element_text(family = "Georgia"),
                panel.background = element_rect(fill = "#F1E4F3"),
                plot.background = element_rect(fill = "#F1E4F3"),
                legend.background = element_rect(fill = "#F1E4F3"))
        
        ggplotly(p, tooltip = "text")
      })
    }
  })
}  

shinyApp(ui = ui, server = server)


