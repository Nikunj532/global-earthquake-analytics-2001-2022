 -------------------------------------------------------------
# Project: Earthquake Data Analysis
# File: 01_clean_data.R
# Purpose: Clean raw earthquake dataset and prepare it for analysis
# Tools: R + tidyverse + lubridate + janitor
# -------------------------------------------------------------

# ---------------------------
# Step 1: Load Required Libraries
# ---------------------------
# (Run install.packages() once if you don’t have these)
library(tidyverse)
library(lubridate)
library(janitor)

# ---------------------------
# Step 2: Load the Raw Dataset
# ---------------------------
data <- read_csv(
  "C:\\Users\\Dell\\Desktop\\Earth Quack\\earthquake_data.csv",
  locale = locale(encoding = "UTF-8")
)

# Peek at data
head(data)
glimpse(data)

# ---------------------------
# Step 3: Check Missing Values
# ---------------------------
colSums(is.na(data))

# ---------------------------
# Step 4: Remove Unwanted Columns
# ---------------------------
# Drop columns that have too many missing values or are not useful
data <- select(data, -continent, -alert, -net, -nst, -dmin)

# ---------------------------
# Step 5: Handle Missing Location & Country
# ---------------------------
# Replace missing location with "Unknown"
if ("location" %in% names(data)) {
  data$location[is.na(data$location)] <- "Unknown"
}

# Try to extract country from location if missing
if ("country" %in% names(data)) {
  data$country <- ifelse(
    is.na(data$country) & grepl(",", data$location),
    trimws(sub(".*,", "", data$location)),  # Take text after comma
    data$country
  )
  data$country[is.na(data$country)] <- "Unknown"
}

# ---------------------------
# Step 6: Fix Incomplete Titles (e.g., “M 7.0 -”)
# ---------------------------
if ("title" %in% names(data)) {
  data$title <- ifelse(
    grepl("^M\\s*[0-9.]+\\s*-$", data$title),
    paste(data$title, ifelse(is.na(data$country), "Unknown Location", data$country)),
    data$title
  )
}

# ---------------------------
# Step 7: Convert Data Types
# ---------------------------
if ("date_time" %in% names(data)) {
  library(lubridate)
  
  # Parse using dmy_hm() → day-month-year hour:minute
  data$date_time <- dmy_hm(data$date_time, tz = "UTC")
}

# --- Convert numeric columns safely ---
num_cols <- c("magnitude", "depth", "sig", "mmi", "cdi", "gap")
for (col in num_cols) {
  if (col %in% names(data)) {
    data[[col]] <- as.numeric(data[[col]])
  }
}

# --- Convert tsunami column to integer ---
if ("tsunami" %in% names(data)) {
  data$tsunami <- as.integer(data$tsunami)
}

# ---------------------------
# Step 8: Remove Duplicates
# ---------------------------
data <- distinct(data)
if (all(c("date_time", "latitude", "longitude") %in% names(data))) {
  data <- distinct(data, date_time, latitude, longitude, .keep_all = TRUE)
}

# ---------------------------
# Step 9: Remove Outliers
# ---------------------------
if ("magnitude" %in% names(data)) {
  data <- data %>% filter(magnitude >= 0 & magnitude <= 9)
}
if ("depth" %in% names(data)) {
  data <- data %>% filter(depth >= 0 & depth <= 700)
}

# ---------------------------
# Step 10: Clean Column Names & Text Fields
# ---------------------------
# Make all column names lowercase_with_underscores
data <- clean_names(data)

# Remove extra spaces in text fields
text_cols <- c("title", "location", "country", "magtype")
text_cols <- text_cols[text_cols %in% names(data)]
data[text_cols] <- lapply(data[text_cols], trimws)

# ---------------------------
# Step 11: Save the Cleaned Dataset
# ---------------------------
write_csv(data, "C:\\Users\\Dell\\Desktop\\Earth Quack\\earthquake_cleaned.csv")

cat("✅ Data cleaning completed successfully!\n")
cat("✅ Cleaned file saved as 'earthquake_cleaned.csv'\n")

# ---------------------------
# Step 12: Final Quality Check
# ---------------------------
cat("Total Rows:", nrow(data), "\n")
cat("Total Columns:", ncol(data), "\n")
cat("Missing Values After Cleaning:\n")
print(colSums(is.na(data)))

head(data)
