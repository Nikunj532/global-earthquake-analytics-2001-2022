# ============================
# 🌍 Earthquake Data Analysis (Clean + EDA)
# ============================

# --- Step 0: Load Libraries ---
library(tidyverse)
library(lubridate)
library(ggplot2)

# --- Step 1: Import Cleaned Dataset ---
data <- read.csv("C:\\Users\\Dell\\Desktop\\Earth Quack\\earthquake_cleaned.csv")

# --- Step 2: Derived Values (for richer insights) ---
data <- data %>%
  mutate(
    year = year(date_time),
    month = month(date_time, label = TRUE),
    depth_category = case_when(
      depth < 70 ~ "Shallow",
      depth >= 70 & depth < 300 ~ "Intermediate",
      TRUE ~ "Deep"
    )
  )

# ============================
# Step 3: Earthquake Frequency by Year (Bar Chart)
# ============================
yearly_counts <- data %>%
  group_by(year) %>%
  summarise(total_quakes = n())

ggplot(yearly_counts, aes(x = factor(year), y = total_quakes)) +
  geom_col(fill = "#0073CFFF") +
  geom_text(aes(label = total_quakes), vjust = -0.4, size = 3.5) +
  labs(
    title = "Yearly Earthquake Frequency (2001–2022)",
    x = "Year",
    y = "Number of Earthquakes"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    plot.title = element_text(face = "bold", hjust = 0.5)
  )

# ============================
# Step 4: Top 10 Most Earthquake-Prone Countries
# ============================
top_countries <- data %>%
  filter(!is.na(country), country != "NA") %>%
  group_by(country) %>%
  summarise(total_quakes = n()) %>%
  arrange(desc(total_quakes)) %>%
  head(10)

ggplot(top_countries, aes(x = reorder(country, total_quakes), y = total_quakes, fill = country)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = total_quakes), hjust = -0.1, size = 3.5) +
  coord_flip() +
  labs(
    title = "Top 10 Most Earthquake-Prone Countries",
    x = "Country",
    y = "Number of Earthquakes"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text.y = element_text(size = 10)
  )

# ============================
# Step 5: Magnitude vs Depth (Insightful Correlation)
# ============================
ggplot(data, aes(x = depth, y = magnitude, color = depth_category)) +
  geom_point(alpha = 0.6, size = 2) +
  labs(
    title = "Relationship Between Earthquake Depth and Magnitude",
    x = "Depth (km)",
    y = "Magnitude",
    color = "Depth Category"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5)
  )

# ============================
# Step 6: Summary Insights Table
# ============================
summary_insights <- data %>%
  summarise(
    Total_Earthquakes = n(),
    Avg_Magnitude = round(mean(magnitude, na.rm = TRUE), 2),
    Max_Magnitude = max(magnitude, na.rm = TRUE),
    Min_Magnitude = min(magnitude, na.rm = TRUE),
    Avg_Depth_km = round(mean(depth, na.rm = TRUE), 2),
    Max_Depth_km = max(depth, na.rm = TRUE),
    Shallow_Quakes = sum(depth_category == "Shallow", na.rm = TRUE),
    Intermediate_Quakes = sum(depth_category == "Intermediate", na.rm = TRUE),
    Deep_Quakes = sum(depth_category == "Deep", na.rm = TRUE)
  )
print(summary_insights)

# ============================
# ✅ End of EDA Script
# ============================
