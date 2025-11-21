# ============================
# Earthquake Modeling (Final)
# ============================

# Step 1: Load libraries
library(tidyverse)
library(ggplot2)

# Step 2: Import cleaned dataset
data <- read.csv("C:\\Users\\Dell\\Desktop\\Earth Quack\\earthquake_cleaned.csv")

# Step 3: Data Preparation
data <- data %>%
  filter(!is.na(magnitude), !is.na(depth)) %>%
  mutate(
    year = lubridate::year(date_time),
    depth_category = case_when(
      depth < 70 ~ "Shallow",
      depth >= 70 & depth < 300 ~ "Intermediate",
      TRUE ~ "Deep"
    )
  )

# ============================
# Step 4: Correlation Analysis
# ============================

numeric_data <- data %>%
  select(magnitude, depth, cdi, mmi, sig, gap, tsunami) %>%
  na.omit()

cor_matrix <- round(cor(numeric_data), 2)
print("Correlation Matrix:")
print(cor_matrix)

# Visualize correlation
corr_df <- as.data.frame(as.table(cor_matrix))
ggplot(corr_df, aes(Var1, Var2, fill = Freq)) +
  geom_tile(color = "white") +
  scale_fill_gradient2(low = "#56B1F7", mid = "white", high = "#132B43",
                       midpoint = 0, limit = c(-1, 1), space = "Lab",
                       name = "Correlation") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, vjust = 1, hjust = 1)) +
  labs(title = "Correlation Heatmap of Key Numeric Variables", x = "", y = "")

# ============================
# Step 5: Multiple Linear Regression
# ============================

model_data <- data %>%
  select(magnitude, depth, cdi, mmi, sig, tsunami, gap) %>%
  na.omit()

model <- lm(magnitude ~ depth + cdi + mmi + sig + tsunami + gap, data = model_data)
summary(model)

# Visualize relationship with fitted values
model_data$predicted <- predict(model)

ggplot(model_data, aes(x = predicted, y = magnitude)) +
  geom_point(alpha = 0.6, color = "#2E86C1") +
  geom_smooth(method = "lm", se = TRUE, color = "darkred") +
  labs(
    title = "Actual vs Predicted Magnitude (Multiple Regression)",
    x = "Predicted Magnitude",
    y = "Actual Magnitude"
  ) +
  theme_minimal()

# ============================
# Step 6: ANOVA - Effect of Depth Category & Tsunami
# ============================

anova_result <- aov(magnitude ~ depth_category + tsunami, data = data)
summary(anova_result)

# Boxplot for magnitude by depth category
ggplot(data, aes(x = depth_category, y = magnitude, fill = depth_category)) +
  geom_boxplot(alpha = 0.7, show.legend = FALSE) +
  labs(
    title = "Magnitude Distribution by Depth Category",
    x = "Depth Category",
    y = "Magnitude"
  ) +
  theme_minimal()

# ============================
# Step 7: Save Model Outputs
# ============================

sink("C:\\Users\\Dell\\Desktop\\Earth Quack\\final_model_summary.txt")
cat("===== Earthquake Modeling Report =====\n\n")

cat("Correlation Matrix:\n")
print(cor_matrix)
cat("\n---------------------------------------\n\n")

cat("Multiple Linear Regression Summary:\n")
print(summary(model))
cat("\n---------------------------------------\n\n")

cat("ANOVA Results (Depth Category & Tsunami):\n")
print(summary(anova_result))
sink()

cat("✅ Modeling complete! Results saved to 'final_model_summary.txt'\n")
