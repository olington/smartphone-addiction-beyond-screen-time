# =============================================================================
# Smartphone Addiction Is About More Than Screen Time
# Data preparation and visualisations (R + ggplot2)
#
# Data: Phone Addiction dataset, Kaggle (Sukhadiya, 2025).
#       Save the CSV as data/phone_addiction.csv (see data/README.md).
#
# Before running: check that the column names and cut-offs in the SETTINGS
# block below match your copy of the dataset.
# =============================================================================

library(tidyverse)

# ---- SETTINGS ---------------------------------------------------------------
data_path <- "data/phone_addiction.csv"

# Age group boundaries (upper limits) and labels
age_breaks <- c(-Inf, 12, 19, 25, 40, 60, Inf)
age_labels <- c("Child", "Teen", "Young Adult", "Adult", "Middle Age", "Old")

# Addiction_Level (1-10) cut-offs for the three categories
addiction_breaks <- c(-Inf, 4, 7, Inf)
addiction_labels <- c("Slightly Addicted", "Moderately Addicted", "Severely Addicted")

# Colour palette used throughout
col_blue   <- "#B3DDF2"
col_brown  <- "#9C7C50"
col_green  <- "#7D9A7E"
col_accent <- "#A62A2A"
fig_dir    <- "figures"
# -----------------------------------------------------------------------------

theme_story <- theme_minimal(base_size = 12) +
  theme(
    plot.title       = element_text(face = "bold", hjust = 0.5),
    plot.subtitle    = element_text(hjust = 0.5),
    panel.background = element_rect(fill = "grey95", colour = NA)
  )

save_fig <- function(plot, name) {
  ggsave(file.path(fig_dir, name), plot, width = 8, height = 6, dpi = 120)
}

# ---- 1. Load and prepare ----------------------------------------------------
phone <- read_csv(data_path) %>%
  select(-any_of(c("Name", "Location"))) %>%
  mutate(
    Age_Group = cut(Age, breaks = age_breaks, labels = age_labels),
    Addiction_Category = cut(Addiction_Level, breaks = addiction_breaks,
                             labels = addiction_labels)
  )

glimpse(phone)

# ---- PART 1: Context ----------------------------------------------------------

# Fig 1 - Age group distribution (largest group highlighted)
age_counts <- phone %>% count(Age_Group) %>%
  mutate(highlight = n == max(n))

p1 <- ggplot(age_counts, aes(Age_Group, n, fill = highlight)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = n), vjust = -0.4) +
  scale_fill_manual(values = c(`TRUE` = col_brown, `FALSE` = col_blue), guide = "none") +
  labs(title = "Age Group Distribution of Participants",
       x = "Age Group", y = "Number of Users") +
  theme_story
save_fig(p1, "01_age_group_distribution.png")

# Fig 2 - Phone usage purpose (top purpose highlighted)
purpose_counts <- phone %>% count(Phone_Usage_Purpose, sort = TRUE) %>%
  mutate(Phone_Usage_Purpose = fct_reorder(Phone_Usage_Purpose, n, .desc = TRUE),
         highlight = n == max(n))

p2 <- ggplot(purpose_counts, aes(Phone_Usage_Purpose, n, fill = highlight)) +
  geom_col(width = 0.5) +
  geom_text(aes(label = n), vjust = -0.4) +
  scale_fill_manual(values = c(`TRUE` = col_accent, `FALSE` = col_blue), guide = "none") +
  labs(title = "How Participants Use Their Phones",
       x = "Phone Usage Purpose", y = "Frequency") +
  theme_story +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
save_fig(p2, "02_phone_usage_purpose.png")

# Fig 3 - Distribution of daily usage hours
p3 <- ggplot(phone, aes(Daily_Usage_Hours)) +
  geom_histogram(binwidth = 0.6, fill = col_brown, colour = "black", alpha = 0.8) +
  labs(title = "Phone Use Distribution",
       x = "Daily Phone Usage (Hours)", y = "Frequency") +
  theme_story
save_fig(p3, "03_daily_usage_histogram.png")

# ---- PART 2: Exploration ------------------------------------------------------

# Fig 4 - Addiction score distribution (top bin highlighted)
p4 <- ggplot(phone, aes(Addiction_Level)) +
  geom_histogram(aes(fill = after_stat(count == max(count))), bins = 10) +
  scale_fill_manual(values = c(`TRUE` = col_brown, `FALSE` = col_blue), guide = "none") +
  labs(title = "Smartphone Addiction Scores Among Participants",
       subtitle = "Addiction scores are grouped into 10 score ranges",
       x = "Addiction Level", y = "Number of Users") +
  theme_story
save_fig(p4, "04_addiction_score_distribution.png")

# Fig 5 - Anxiety by addiction category, means shown as diamonds
p5 <- ggplot(phone, aes(Addiction_Category, Anxiety_Level)) +
  geom_boxplot(fill = "skyblue2", alpha = 0.8) +
  stat_summary(fun = mean, geom = "point", shape = 18, size = 4) +
  labs(title = "Do Anxiety Levels Increase With Smartphone Addiction?",
       subtitle = "Black diamonds indicate mean anxiety score for each category",
       x = "Addiction Category", y = "Anxiety Level") +
  theme_story
save_fig(p5, "05_anxiety_by_addiction_category.png")

# Fig 6 - Social interaction vs daily usage, with linear trend
p6 <- ggplot(phone, aes(Daily_Usage_Hours, Social_Interactions)) +
  geom_point(colour = "steelblue", alpha = 0.6, size = 1) +
  geom_smooth(method = "lm", se = FALSE, colour = "black", linetype = "dashed") +
  labs(title = "Does Increased Phone Usage Affect Social Interaction?",
       subtitle = "Dashed line shows the overall trend",
       x = "Daily Phone Usage (Hours)", y = "Social Interaction Score") +
  theme_story
save_fig(p6, "06_social_interaction_vs_usage.png")

# ---- PART 3: Insight ----------------------------------------------------------

# Fig 7 - Behaviour patterns by addiction category (faceted)
behaviour_long <- phone %>%
  select(Addiction_Category, Apps_Used_Daily, Time_on_Gaming, Sleep_Hours) %>%
  pivot_longer(-Addiction_Category, names_to = "Variable", values_to = "Value") %>%
  mutate(Variable = recode(Variable,
                           Apps_Used_Daily = "Apps Used Daily",
                           Time_on_Gaming  = "Gaming Activity",
                           Sleep_Hours     = "Sleep Duration"))

p7 <- ggplot(behaviour_long, aes(Addiction_Category, Value, fill = Addiction_Category)) +
  geom_boxplot() +
  facet_wrap(~ Variable, scales = "free_y") +
  scale_fill_manual(values = c(col_green, col_brown, col_blue),
                    name = "Addiction Category") +
  labs(title = "Different Behaviour Patterns In Our Addiction Categories",
       x = NULL, y = "Variable Values") +
  theme_story +
  theme(axis.text.x = element_blank())
save_fig(p7, "07_behaviour_patterns_by_addiction_category.png")
