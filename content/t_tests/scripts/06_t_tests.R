# ==========================================================
# Activity 6 - T-Tests: One, Two, Paired
# Name:
# Date:
#
# Save as scripts/06_t_tests.R
#
# The libraries, the source() line, the data read and the
# raw-needle plots (Section 1) are written for you.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_data. Read it, then type the
# real code UNDER it, using the pine needles. The code is on
# the activity page.
#
# Every t-test is the same four steps:
#   average out pseudoreplication  ->  check assumptions
#   ->  t.test()  ->  report t, df and p
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(tidyverse)
library(janitor)   # round_half_up(), used inside summary_stats()
library(car)       # leveneTest()

# theme_regular() and summary_stats() live in this tools script
source("themes_functions/r_themes_and_functions.R")

invisible(NULL)


# ---- 1 The data and the raw needles ----------------------
pine_df <- read_csv("data/pine_data.csv")

# every needle we measured: 64 rows
raw_box_plot <- pine_df %>%
  ggplot(aes(side, needle_length_mm)) +
  geom_boxplot() +
  geom_point(position = position_jitter(width = 0.08)) +
  theme_regular(base_size = 10)

raw_box_plot

# mean +/- SE of all 64 needles: n = 32 per side is fake
raw_mean_se_plot <- pine_df %>%
  ggplot(aes(side, needle_length_mm)) +
  stat_summary(fun = mean, geom = "point") +
  stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.2) +
  theme_regular(base_size = 10)

raw_mean_se_plot

invisible(NULL)


# ---- 2 Average away pseudoreplication --------------------
# EXAMPLE
#   my_means_df <- my_data %>%
#     group_by(plot, treatment) %>%
#     summarise(height = mean(height, na.rm = TRUE),
#               .groups = "drop")
#
#   summary_stats(my_means_df$height)           # all rows together
#   my_means_df %>%
#     group_by(treatment) %>%
#     reframe(summary_stats(height))            # by group
#
# Swap: my_data -> pine_df, plot -> team, treatment -> side,
# height -> needle_length_mm. Call the new table p_df.




invisible(NULL)


# ---- 3 The same plots after averaging --------------------
# EXAMPLE
#   my_means_df %>%
#     ggplot(aes(treatment, height)) +
#     geom_boxplot() +
#     geom_point() +
#     theme_regular(base_size = 10)
#
#   my_means_df %>%                            # mean +/- SE
#     ggplot(aes(treatment, height)) +
#     stat_summary(fun = mean, geom = "point") +
#     stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.2) +
#     theme_regular(base_size = 10)
#
#   my_means_df %>%                            # one line per plot
#     ggplot(aes(treatment, height, group = plot)) +
#     geom_line() +
#     geom_point() +
#     theme_regular(base_size = 10)
#
# Swap: my_means_df -> p_df, treatment -> side,
# height -> needle_length_mm, plot -> team.
# Call them box_plot, mean_se_plot and slope_plot.




invisible(NULL)


# ---- 4 One-sample t-test, two-tailed ---------------------
# EXAMPLE
#   my_one_df <- my_means_df %>% filter(treatment == "control")
#
#   qqnorm(my_one_df$height)                   # normality
#   qqline(my_one_df$height)
#   shapiro.test(my_one_df$height)
#
#   my_one_model <- t.test(my_one_df$height, mu = 20)
#   my_one_model
#
# Swap: my_means_df -> p_df, "control" -> "shady", treatment -> side,
# height -> needle_length_mm, mu = 20 -> mu = 15.
# Call the data shady_df and the test one_sample_model.




invisible(NULL)


# ---- 5 One-tailed, and the wrong tail --------------------
# EXAMPLE
#   t.test(my_one_df$height, mu = 20, alternative = "less")
#
#   qt(0.975, df = 3)    # two-tailed critical value
#   qt(0.95,  df = 3)    # one-tailed critical value
#
#   t.test(my_one_df$height, mu = 20, alternative = "greater")
#
# Swap: my_one_df$height -> shady_df$needle_length_mm, mu = 20 -> mu = 15.
# Save the "less" test as one_tailed_model.




invisible(NULL)


# ---- 6 Two-sample assumptions ----------------------------
# EXAMPLE
#   my_means_df %>%
#     group_by(treatment) %>%
#     summarize(shapiro_p = shapiro.test(height)$p.value,
#               .groups = "drop")
#
#   leveneTest(height ~ factor(treatment), data = my_means_df)
#
# Swap: my_means_df -> p_df, treatment -> side,
# height -> needle_length_mm.




invisible(NULL)


# ---- 7 Two-sample t-test and Welch -----------------------
# EXAMPLE
#   my_student_model <- t.test(height ~ treatment, data = my_means_df,
#                              var.equal = TRUE)
#   my_welch_model   <- t.test(height ~ treatment, data = my_means_df,
#                              var.equal = FALSE)
#
# Swap: my_means_df -> p_df, treatment -> side,
# height -> needle_length_mm.
# Call them two_sample_model and welch_model.




invisible(NULL)


# ---- 8 Paired t-test -------------------------------------
# EXAMPLE
#   my_wide_df <- my_means_df %>%
#     pivot_wider(names_from = treatment, values_from = height)
#
#   my_paired_model <- t.test(my_wide_df$control, my_wide_df$treated,
#                             paired = TRUE)
#
#   my_student_model$p.value                   # compare the p-values
#   my_paired_model$p.value
#
#   my_diff_df <- my_wide_df %>%               # paired = one-sample on differences
#     mutate(difference = treated - control)
#   my_diff_model <- t.test(my_diff_df$difference, mu = 0)
#
# Swap: my_means_df -> p_df, treatment -> side, height -> needle_length_mm,
# control -> shady, treated -> sunny.
# Call them p_wide_df, paired_model, diff_df and diff_model.
# Compare with two_sample_model$p.value from Section 7.




invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 2 (Comparing Two Groups) covers this session and
# is posted with Non-Parametric T-Tests - start a new script.
# ==========================================================
