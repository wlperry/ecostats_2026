# ==========================================================
# Activity 03 - Describing Your Data
# Name:
# Date:
#
# Save as scripts/03_descriptive_stats.R
#
# The libraries, the data read, the n() trap, the two-stage
# summary, the first plot and the saving are written for you.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_data. Read it, then type the
# real code UNDER it, using today's data. The code is on
# the activity page.
#
# Every summary in this course is the same recipe:
#   data %>% group_by(group) %>%
#     summarize(n = sum(!is.na(y)), mean = mean(y, na.rm = TRUE),
#               sd = sd(y, na.rm = TRUE), se = sd / sqrt(n))
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(skimr)      # skim()
library(tidyverse)

invisible(NULL)


# ---- 1 Load and split the data ---------------------------
pine_df <- read_csv("data/pine_data.csv")

names(pine_df)                           # check against the table

shady_df <- pine_df %>% filter(side == "shady")
sunny_df <- pine_df %>% filter(side == "sunny")

shady_df
sunny_df

invisible(NULL)


# ---- 2 Centre and spread ---------------------------------
# EXAMPLE
#   my_data %>%
#     summarize(mean_y = mean(y),
#               med_y  = median(y),
#               var_y  = var(y),
#               sd_y   = sd(y))
#
# Swap: my_data -> shady_df, then sunny_df;
#       y -> needle_length_mm




invisible(NULL)


# ---- 3 Quantiles, range and IQR --------------------------
# EXAMPLE
#   my_data %>%
#     summarize(min_y   = min(y),
#               q25_y   = quantile(y, 0.25),
#               med_y   = median(y),
#               q75_y   = quantile(y, 0.75),
#               max_y   = max(y),
#               range_y = max_y - min_y,
#               iqr_y   = IQR(y))
#
# Swap: my_data -> shady_df, then sunny_df;
#       y -> needle_length_mm




invisible(NULL)


# ---- 4 The n() trap --------------------------------------
na_demo_df <- tibble(length_mm = c(4, 3, NA, 7, NA))

na_demo_df %>%
  summarize(
    rows        = n(),                     # every row, missing values included
    missing     = sum(is.na(length_mm)),
    real_values = sum(!is.na(length_mm))   # the n you actually want
  )

na_demo_df %>%
  summarize(
    wrong_n  = n(),
    right_n  = sum(!is.na(length_mm)),
    sd_mm    = sd(length_mm, na.rm = TRUE),
    wrong_se = sd_mm / sqrt(wrong_n),
    right_se = sd_mm / sqrt(right_n)
  )

invisible(NULL)


# ---- 5 Standard error and the one-step summary -----------
# EXAMPLE
#   my_data %>%
#     summarize(
#       n      = sum(!is.na(y)),
#       mean_y = round(mean(y, na.rm = TRUE), 2),
#       med_y  = round(median(y, na.rm = TRUE), 2),
#       sd_y   = round(sd(y, na.rm = TRUE), 2),
#       se_y   = round(sd(y, na.rm = TRUE) / sqrt(n), 2)
#     )
#
# Swap: my_data -> shady_df, then sunny_df;
#       y -> needle_length_mm




invisible(NULL)


# ---- 6 Overview and group summaries ----------------------
# EXAMPLE
#   skim(my_data)
#
#   my_stats_df <- my_data %>%
#     group_by(group) %>%
#     summarize(
#       n      = sum(!is.na(y)),
#       mean_y = round(mean(y, na.rm = TRUE), 2),
#       med_y  = round(median(y, na.rm = TRUE), 2),
#       sd_y   = round(sd(y, na.rm = TRUE), 2),
#       se_y   = round(sd(y, na.rm = TRUE) / sqrt(n), 2)
#     )
#   my_stats_df
#
# Swap: my_data -> pine_df; y -> needle_length_mm;
#       group -> side, and call the table side_stats_df.
#       Then do it again grouped by team, and call it
#       team_stats_df.




invisible(NULL)


# ---- 7 The n you report is a choice ----------------------
# stage 1: collapse each tree (team) to one number per side
team_means_df <- pine_df %>%
  group_by(team, side) %>%
  summarize(team_mean_mm = mean(needle_length_mm, na.rm = TRUE),
            .groups = "drop")

team_means_df

# stage 2: summarize those team means
side_correct_df <- team_means_df %>%
  group_by(side) %>%
  summarize(
    n_trees = sum(!is.na(team_mean_mm)),
    mean_mm = round(mean(team_mean_mm), 2),
    se_mm   = round(sd(team_mean_mm) / sqrt(n_trees), 2)
  )

side_correct_df

invisible(NULL)


# ---- 8 See it: boxplot with mean +/- SE ------------------
side_plot <- ggplot(pine_df, aes(x = side, y = needle_length_mm)) +

  # layer 1: the spread of all 64 needles
  geom_boxplot(width = 0.5, fill = NA, outlier.shape = NA) +

  # layer 2: each team's mean, faded, behind the summary
  geom_point(data = team_means_df,
             aes(y = team_mean_mm, color = team),
             position = position_dodge(width = 0.5),
             size = 3, alpha = 0.5) +

  # layer 3: the mean and its standard error, on top
  stat_summary(fun = mean, geom = "point", size = 3) +
  stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.15) +

  labs(x = "Sun exposure",
       y = "Needle length (mm)",
       color = "Field team") +
  theme_bw()

side_plot

# EXAMPLE
#   my_means_plot <- ggplot(my_means_df, aes(x = group, y = mean_y)) +
#     stat_summary(fun = mean, geom = "point", size = 3) +
#     stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.15)
#   my_means_plot
#
# Swap: my_means_df -> team_means_df; group -> side;
#       mean_y -> team_mean_mm; call it honest_plot.
#       The error bars now come from n = 4 trees.




invisible(NULL)


# ---- 9 Save your figure and table ------------------------
dir.create("figures", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)

ggsave("figures/pine_side_mean_se.png",
       plot   = side_plot,
       width  = 5,
       height = 4,
       units  = "in",
       dpi    = 300)

# >> TURN ON: these lines use side_stats_df from Section 6.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# write_csv(side_stats_df, "output/pine_side_stats.csv")

invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# No homework for this session. Homework 2 (Comparing Two
# Groups) covers it and is posted with Non-Parametric T-Tests.
# ==========================================================
