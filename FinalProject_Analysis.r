# Final Project (Top 20 Tracking/Top 10 Reporting)

library(dplyr)
library(ggplot2)

# 1. Load All 7 CSV Files

files <- sort(list.files(pattern = "*.csv"))

all_data <- bind_rows(
  lapply(seq_along(files), function(i) {
    df <- read.csv(files[i])
    df$Day <- i
    df
  })
)

# 2. Clean Data

all_data$Views <- as.numeric(all_data$Views)
all_data$iTunes_Rank <- as.numeric(all_data$iTunes_Rank)
all_data$YouTube_Rank <- as.numeric(all_data$YouTube_Rank)

all_data$Song <- trimws(all_data$Song)
all_data$Artist <- trimws(all_data$Artist)

# 3. Top 20 For Stable/Proper Tracking

top20_data <- all_data %>%
  filter(iTunes_Rank <= 20)

# Q1 — Fastest Rising Song (Top 20 Tracking)

growth <- top20_data %>%
  group_by(Song, Artist) %>%
  summarise(
    Start_Views = Views[which.min(Day)],
    End_Views = Views[which.max(Day)],
    View_Growth = End_Views - Start_Views,
    .groups = "drop"
  ) %>%
  arrange(desc(View_Growth))

# Save Full Q1 (Top 20)
write.csv(growth, "Q1_all_growth_top20.csv", row.names = FALSE)

# Final Top 10 For Reporting
Q1_top10 <- growth %>%
  slice(1:10)

write.csv(Q1_top10, "Q1_fastest_rising_top10.csv", row.names = FALSE)

# Q1 Chart

q1_chart <- ggplot(Q1_top10,
                   aes(x = reorder(Song, View_Growth),
                       y = View_Growth)) +
  geom_col(fill = "red") +
  coord_flip() +
  labs(
    title = "Fastest Rising Songs (Top 20 Tracking → Top 10 Results)",
    x = "Song",
    y = "YouTube View Growth (7 Days)"
  ) +
  theme_minimal(base_size = 14)

print(q1_chart)
ggsave("Q1_chart.png", q1_chart, width = 10, height = 6)

# Q2 — Itunes vs YouTube

ranking <- top20_data %>%
  group_by(Song, Artist) %>%
  summarise(
    Avg_Views = mean(Views),
    Avg_iTunes = mean(iTunes_Rank),
    Avg_YouTube = mean(YouTube_Rank),
    .groups = "drop"
  )

write.csv(ranking, "Q2_ranking_top20.csv", row.names = FALSE)

# Q2 Chart

q2_chart <- ggplot(ranking,
                   aes(x = Avg_iTunes,
                       y = Avg_Views)) +
  geom_point(size = 3, color = "maroon") +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "iTunes Rank vs YouTube Views (Top 20 Tracking)",
    x = "Average iTunes Rank (Lower = Better)",
    y = "Average YouTube Views"
  ) +
  theme_minimal(base_size = 14)

print(q2_chart)
ggsave("Q2_chart.png", q2_chart, width = 10, height = 6)

# Final Top 10 iTunes (Report)

final_top10_itunes <- top20_data %>%
  filter(Day == max(Day)) %>%
  arrange(iTunes_Rank) %>%
  slice(1:10)

write.csv(final_top10_itunes, "final_top10_itunes.csv", row.names = FALSE)

# Complete

cat("Project Complete!\n")