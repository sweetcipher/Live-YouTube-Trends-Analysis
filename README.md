# iTunes Top 20 & YouTube Music Popularity Analysis

## Overview

How does a song's success on the music charts compare to its popularity on YouTube?

This project explores that question by tracking the daily iTunes Top 20 songs over seven days and comparing their chart performance with YouTube video views. Developed in R, the project combines data from two platforms to identify emerging music trends, measure changes in audience engagement, and examine the relationship between chart rankings and video popularity.

Through API integration, data processing, and visualization, the project transforms raw music data into meaningful comparisons and insights.

## Key Features

- **Automated Data Retrieval:** Collects song information and rankings from the iTunes RSS feed and retrieves corresponding video information through the YouTube Data API v3.
- **Cross-Platform Analysis:** Combines iTunes chart positions with YouTube view counts to examine music popularity across different platforms.
- **Seven-Day Trend Tracking:** Consolidates daily datasets to monitor changes in song performance over the collection period.
- **Popularity and Growth Analysis:** Calculates changes in YouTube views to identify the 10 fastest-rising songs.
- **Ranking Comparison:** Examines average iTunes rankings alongside average YouTube views and rankings.
- **Data Visualization:** Uses ggplot2 to create charts that make trends and comparisons easier to interpret.
- **Exportable Results:** Generates organized CSV reports and PNG visualizations for further analysis and presentation.

## Research Questions

### 1. Which Songs Are Rising the Fastest?

Tracks YouTube view growth among songs appearing in the iTunes Top 20. By comparing each song's earliest and latest recorded view counts, the analysis identifies the 10 songs with the greatest increase in views.

The results are presented in a ranked report and horizontal bar chart.

### 2. How Do iTunes Rankings Compare to YouTube Popularity?

Examines whether songs with stronger iTunes chart positions also tend to receive more YouTube views.

The analysis calculates average iTunes rankings, average YouTube rankings, and average video views for each tracked song. A scatter plot with a linear trend line illustrates the relationship between chart performance and YouTube engagement.

## Technologies & Tools

| Technology | Application |
|---|---|
| R | Data collection, processing, and analysis |
| RStudio | Development environment |
| jsonlite | API requests and JSON processing |
| dplyr | Data cleaning, filtering, grouping, and summarization |
| ggplot2 | Statistical data visualization |
| iTunes RSS Feed | Music rankings and song information |
| YouTube Data API v3 | Video searches and view count retrieval |

## Data Collection & Methodology

The project uses two data sources:

**iTunes RSS Feed**
- Retrieves the iTunes Top 100 chart.
- Extracts the first 20 songs.
- Collects song titles, artists, genres, prices, and rankings.

**YouTube Data API v3**
- Searches for matching official music videos using song and artist information.
- Retrieves video URLs and view counts.
- Assigns YouTube rankings based on video popularity.

The daily datasets are saved as CSV files and combined for the final analysis. Data cleaning and organization are performed using R and dplyr before calculating growth and average rankings.

## Visualizations

### Fastest-Rising Songs

Displays the 10 songs with the largest increase in YouTube views during the tracking period.

### iTunes Rankings vs. YouTube Views

Uses a scatter plot and linear trend line to explore the relationship between average iTunes chart positions and average YouTube view counts.

## Project Outputs

| File | Description |
|---|---|
| `Q1_all_growth_top20.csv` | Complete YouTube view growth analysis |
| `Q1_fastest_rising_top10.csv` | Top 10 fastest-rising songs |
| `Q1_chart.png` | YouTube view growth visualization |
| `Q2_ranking_top20.csv` | Average rankings and view counts |
| `Q2_chart.png` | iTunes and YouTube comparison |
| `final_top10_itunes.csv` | Final day's iTunes Top 10 |

## Getting Started

### Requirements

Install the following R packages:

```r
install.packages("jsonlite")
install.packages("dplyr")
install.packages("ggplot2")
```

A Google Cloud API key with YouTube Data API v3 access is also required.

Add your API key to the data collection script:

```r
api_key <- "YOUR_API_KEY"
```

### Running the Project

1. Configure the required R packages and YouTube API key.
2. Run the data collection script once per day for seven days.
3. Save each day's results as a CSV file in the project directory.
4. Run the final analysis script with all seven CSV files available.
5. Review the generated reports and visualizations.

## Project Goal

The goal is to turn daily music rankings and video statistics into a meaningful look at how songs gain popularity across platforms. By combining multiple data sources and applying data analysis techniques, this project demonstrates how programming can be used to collect, organize, and communicate insights from real-world data.