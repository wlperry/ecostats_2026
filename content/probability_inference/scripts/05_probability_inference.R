# ==========================================================
# Activity 05 - Probability and Inference
# Name:
# Date:
#
# Save as scripts/05_probability_inference.R
#
# The libraries, the data read and the summary_stats()
# function are written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is. The code
# for today's data is on the activity page.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(janitor)   # round_half_up()
library(tidyverse)

invisible(NULL)


# ---- 1 The data ------------------------------------------
g_df <- read_csv("data/gray_I3_I8.csv")

i3_df <- g_df %>% filter(lake == "I3")

head(g_df)

invisible(NULL)


# ---- 2 Summary statistics by lake ------------------------
# EXAMPLE
#   my_stats <- my_data %>%
#     group_by(group) %>%
#     summarize(
#       mean_y = mean(y, na.rm = TRUE),
#       sd_y   = sd(y, na.rm = TRUE),
#       n      = sum(!is.na(y)),
#       se_y   = sd_y / sqrt(n),
#       .groups = "drop"
#     )
#   my_stats
#
# Swap: my_stats -> stats_df, my_data -> g_df, group -> lake,
#       y -> length_mm (mean_y -> mean_length, etc.)




invisible(NULL)


# ---- 3 A reusable summary function -----------------------
summary_stats <- function(data, variable) {
  data %>%
    summarize(
      n        = sum(!is.na({{ variable }})),
      mean     = mean({{ variable }}, na.rm = TRUE),
      sd       = sd({{ variable }}, na.rm = TRUE),
      se       = sd / sqrt(n),
      ci_lower = mean - qt(0.975, df = n - 1) * se,
      ci_upper = mean + qt(0.975, df = n - 1) * se,
      .groups  = "drop"
    ) %>%
    mutate(across(c(mean, sd, se, ci_lower, ci_upper),
                  ~ round_half_up(.x, 2)))
}

# EXAMPLE (using the function)
#   my_data %>% group_by(group) %>% summary_stats(y)
#   my_data %>% summary_stats(y)
#
# Swap: my_data -> g_df, group -> lake, y -> length_mm
#       (then try mass_g)




invisible(NULL)


# ---- 4 The normal curve and z-scores ---------------------
# EXAMPLE
#   my_mean <- mean(sub_df$y, na.rm = TRUE)
#   my_sd   <- sd(sub_df$y, na.rm = TRUE)
#
#   sub_df %>%
#     ggplot(aes(x = y)) +
#     geom_histogram(aes(y = after_stat(density)), binwidth = 10) +
#     stat_function(fun = dnorm,
#                   args = list(mean = my_mean, sd = my_sd),
#                   colour = "red")
#
#   sub_df <- sub_df %>% mutate(z_score = (y - my_mean) / my_sd)
#   mean(abs(sub_df$z_score) <= 1, na.rm = TRUE)   # within 1 SD
#
# Swap: sub_df -> i3_df, y -> length_mm,
#       my_mean -> i3_mean, my_sd -> i3_sd




invisible(NULL)


# ---- 5 Area under the curve ------------------------------
# EXAMPLE
#   pnorm(1.64)                       # area to the LEFT
#   qnorm(0.90)                       # z with 90% to its left
#   my_z <- (250 - my_mean) / my_sd   # a value as a z
#   1 - pnorm(my_z)                   # P(longer than 250)
#   my_mean + qnorm(0.90) * my_sd     # a cutoff, in mm
#
# Swap: my_mean -> i3_mean, my_sd -> i3_sd. Today's cutoffs
#       are 300 mm (longer than), the top 5% (qnorm(0.95)),
#       and 240 mm (shorter than).




invisible(NULL)


# ---- 6 Is it really normal? ------------------------------
# EXAMPLE
#   shapiro.test(sub_df$y)          # p < 0.05 = NOT normal
#   sub_df %>%
#     ggplot(aes(sample = y)) +
#     stat_qq() +
#     stat_qq_line(colour = "red")
#
# Swap: sub_df -> i3_df, y -> length_mm. Then compare
#       normal theory with the real fish for > 300 mm:
#       pnorm(300, i3_mean, i3_sd) vs mean(i3_df$length_mm > 300)




invisible(NULL)


# ---- 7 SD, SE and confidence intervals -------------------
# EXAMPLE
#   my_n  <- sum(!is.na(sub_df$y))
#   my_se <- my_sd / sqrt(my_n)
#   t_crit <- qt(0.975, df = my_n - 1)
#   my_mean - t_crit * my_se          # lower
#   my_mean + t_crit * my_se          # upper
#   t.test(sub_df$y)$conf.int         # R's check
#   sub_df %>% summary_stats(y)       # your function's check
#
#   set.seed(42)
#   small_df <- sub_df %>% slice_sample(n = 10)  # z vs t
#
# Swap: sub_df -> i3_df, y -> length_mm,
#       my_* -> i3_* (ci_lower, ci_upper for the bounds)




invisible(NULL)


# ---- 8 One- and two-sample t-tests -----------------------
# EXAMPLE
#   t.test(sub_df$y, mu = 100)                   # one-sample
#   t.test(y ~ group, data = my_data,
#          alternative = "less")                 # two-sample
#
# Swap: sub_df -> i3_df, y -> length_mm, mu = 100 -> 260,
#       group -> lake, my_data -> g_df




invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
# ==========================================================
