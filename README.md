# Love-Songs-Shiny-App
Interactive R Shiny app visualizing the evolution of Billboard love songs (1955–2024) using data from The Pudding. Analyzes emotional shifts from "Serenade" to "Heartache" and the rise in chart longevity. Features dynamic filtering and interactive Plotly visuals to show how modern music reflects evolving relationship trends.

# Is the Love Song Dying? | Interactive Data Visualization

This interactive Shiny web application explores the evolution of love songs on the Billboard charts from 1955 to 2024. Using data curated by [The Pudding](https://pudding.cool/2024/05/love-songs/), the app analyzes how emotional themes and chart longevity have shifted over seven decades.

## 🚀 Project Highlights
* **Interactive Exploration:** Filter nearly 70 years of music by artist, song title, debut year, and emotional category.
* **Trend Analysis:** Visualizes the transition from classic "Serenades" to modern "Heartache" and "It's Complicated" narratives.
* **Dynamic Visuals:** Built with `ggplot2` and `plotly` to provide interactive tooltips and zoomable data points.
* **Custom UI:** Designed with a themed CSS interface to enhance user experience and match the data's aesthetic.

## 🛠️ Tech Stack
* **Language:** R
* **Framework:** Shiny
* **Libraries:** `dplyr`, `ggplot2`, `plotly`
* **Styling:** CSS & HTML

## 📊 Key Findings
* **Chart Longevity:** Top hits now stay in the Top 10 for 30–40 weeks on average, a significant increase from the sub-20-week trends of the 1950s-1980s.
* **Emotional Evolution:** The "Love Song" isn't dying; it is evolving to reflect modern relationships, with categories like "Heartache" showing the highest resonance with current listeners.

## 📖 How to Run
1. Ensure you have R and RStudio installed.
2. Clone this repository.
3. Place `Pudding_Love_songs.csv` in the root directory.
4. Install dependencies: 
   `install.packages(c("shiny", "dplyr", "plotly", "ggplot2"))`
5. Run the app using `shiny::runApp()`.

## 📜 Data Source
Data provided by **The Pudding** from their "Is the Love Song Dying?" research.
