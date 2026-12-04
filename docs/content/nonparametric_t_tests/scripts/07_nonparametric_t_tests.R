# ==========================================================
# Activity 07 - Non-Parametric t-tests
# Name:
# Date:
#
# Save as scripts/07_nonparametric_t_tests.R
#
# The libraries, the tools script and the data reads are
# written for you, and so are Sections 1, 5, 8 and 10.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_data. Read it, then type the
# real code UNDER it, using today's data. The code is on
# the activity page.
#
# The recipe for two groups:
#   check the assumptions  ->  transform or switch test
#   ->  run the tests side by side  ->  compare them
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(tidyverse)
library(janitor)     # round_half_up(), used inside summary_stats()
library(car)         # leveneTest()
library(patchwork)   # combining plots
library(perm)        # permTS()
library(effectsize)  # cohens_d()

source("themes_functions/r_themes_and_functions.R")

invisible(NULL)


# ---- 1 Pine needles: the data ----------------------------
# Written for you: our own needles, summarised per tree
pine_df <- read_csv("data/pine_data.csv")

# same two-stage summary as the t-test lecture
p_df <- pine_df %>%
  group_by(team, side) %>%
  summarise(needle_length_mm = mean(needle_length_mm, na.rm = TRUE),
            .groups = "drop")

p_wide_df <- p_df %>%
  pivot_wider(names_from = side, values_from = needle_length_mm)

p_wide_df

invisible(NULL)


# ---- 2 Assumptions and effect size -----------------------
# EXAMPLE
#   shapiro.test(my_data$y[my_data$group == "a"])  # one group
#   leveneTest(y ~ factor(group), data = my_data)
#
#   my_diffs <- my_wide$b - my_wide$a
#   mean(my_diffs) / sd(my_diffs)                  # d by hand
#   cohens_d(my_wide$b, my_wide$a, paired = TRUE)  # with a CI
#   my_t / sqrt(my_n)                              # t = d * sqrt(n)
#
# Swap: my_data -> pine_df, y -> needle_length_mm,
#       group -> side ("sunny", "shady"), my_wide -> p_wide_df
#       (a = sunny, b = shady). For the last line use the
#       paired t from last week, 2.7227, and n = 4.




invisible(NULL)


# ---- 3 The rank tests and the floor ----------------------
# EXAMPLE
#   wilcox.test(y ~ group, data = my_df)           # Mann-Whitney
#   wilcox.test(my_wide$b, my_wide$a, paired = TRUE)  # signed-rank
#   2 / 2^my_pairs                    # smallest possible p
#
# Swap: my_df -> p_df, y -> needle_length_mm, group -> side,
#       my_wide -> p_wide_df, my_pairs -> 4




invisible(NULL)


# ---- 4 Lake trout and NE 12 ------------------------------
# EXAMPLE
#   my_df <- read_csv("data/my_file.csv")
#   my_df %>% filter(!is.na(y)) %>%
#     group_by(grp, y) %>% summarise(count = n(), .groups = "drop_last") %>%
#     arrange(desc(count)) %>% slice(1)          # the mode
#   sub_df <- my_df %>% filter(grp == "a") %>% filter(!is.na(y))
#   pair_df <- my_df %>% filter(grp %in% c("a", "b")) %>% filter(!is.na(y))
#   shapiro.test(sub_df$y)
#
# Swap: my_df -> lt_df (data/lake_trout.csv), y -> mass_g,
#       grp -> lake, sub_df -> ne12_df ("NE 12"),
#       pair_df -> in_df ("NE 12" and "Island Lake")




invisible(NULL)


# ---- 5 Look at the lake trout ----------------------------
# Written for you: four plots of NE 12, then both lakes
# >> TURN ON: these lines use ne12_df and in_df from Section 4.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# ne12_histo_plot <- ggplot(ne12_df, aes(x = mass_g)) +
#   geom_histogram(binwidth = 200) +
#   labs(x = "mass (g)", y = "Frequency")

# ne12_dot_plot <- ggplot(ne12_df, aes(x = mass_g, y = "")) +
#   geom_dotplot(binwidth = 60, stackdir = "center",
#                fill = "darkblue", dotsize = 0.5) +
#   labs(title = "Dotplot", x = "Mass (g)", y = "")

# ne12_box_plot <- ggplot(ne12_df, aes(y = mass_g)) +
#   geom_boxplot(fill = "darkblue") +
#   labs(y = "Mass (g)", x = "") +
#   coord_flip()

# ne12_qq_plot <- ggplot(ne12_df, aes(sample = mass_g)) +
#   stat_qq(color = "darkblue") +
#   stat_qq_line() +
#   labs(title = "QQ Plot", x = "Theoretical Quantiles",
#        y = "Sample Quantiles") +
#   theme_regular(base_size = 10) +
#   theme(plot.title = element_text(hjust = 0.5))

# combined_stats_plot <- (ne12_histo_plot + ne12_dot_plot) /
#   (ne12_box_plot + ne12_qq_plot)
# combined_stats_plot

# hist_plot <- in_df %>%
#   ggplot(aes(x = mass_g, fill = lake)) +
#   geom_histogram(bins = 20, alpha = 0.7) +
#   labs(x = "Mass (g)", y = "Count") +
#   theme_regular(base_size = 10) +
#   facet_wrap(~lake, scales = "free_y")
# hist_plot

# qq_plot <- in_df %>%
#   ggplot(aes(sample = mass_g, color = lake)) +
#   stat_qq() +
#   stat_qq_line() +
#   labs(title = "QQ Plot for Normality Check",
#        x = "Theoretical Quantiles", y = "Sample Quantiles") +
#   theme_regular(base_size = 10) +
#   facet_wrap(~lake)
# qq_plot

invisible(NULL)


# ---- 6 Two lakes: do the assumptions hold? ---------------
# EXAMPLE
#   my_df %>% group_by(grp) %>% reframe(summary_stats(y))
#
#   my_df %>% group_by(grp) %>%
#     summarize(
#       shapiro_stat    = shapiro.test(y)$statistic,
#       shapiro_p_value = shapiro.test(y)$p.value,
#       normal_distribution = if_else(shapiro_p_value > 0.05,
#                                     "Normal", "Non-normal"))
#
#   leveneTest(y ~ factor(grp), data = my_df)
#
# Swap: my_df -> in_df, y -> mass_g, grp -> lake;
#       call the results summary_by_lake, normality_results
#       and levene_result




invisible(NULL)


# ---- 7 Transform: log10 ----------------------------------
# EXAMPLE
#   my_df <- my_df %>% mutate(log_y = log10(y))
#   ggplot(my_df, aes(x = log_y, fill = grp)) +
#     geom_histogram(bins = 20) + facet_wrap(~grp)
#   ggplot(my_df, aes(sample = log_y, color = grp)) +
#     stat_qq() + stat_qq_line() + facet_wrap(~grp)
#   (the by-group Shapiro-Wilk and Levene of Section 6, on log_y)
#
# Swap: my_df -> in_df, y -> mass_g, log_y -> log_mass,
#       grp -> lake; keep the name log_normality_results and
#       levene_log_result




invisible(NULL)


# ---- 8 Back-transform to the geometric mean --------------
# Written for you: back-transform mean +/- SE separately
# >> TURN ON: these lines use in_df (Section 4) with log_mass added in Section 7.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# back_transformed <- in_df %>%
#   group_by(lake) %>%
#   summarise(
#     n = n(),
#     mean_log = mean(log_mass),
#     sd_log = sd(log_mass),
#     se_log = sd_log / sqrt(n),
#     geometric_mean = 10^mean_log,
#     lower_se = 10^(mean_log - se_log),
#     upper_se = 10^(mean_log + se_log),
#     arithmetic_mean = mean(mass_g)
#   )

# back_transformed %>%
#   select(lake, mean_log, geometric_mean, arithmetic_mean)

# # note the error bars are not symmetrical
# geo_mean_plot <- back_transformed %>%
#   ggplot(aes(x = lake, y = geometric_mean, fill = lake)) +
#   geom_bar(stat = "identity", width = 0.5, alpha = 0.7) +
#   geom_errorbar(aes(ymin = lower_se, ymax = upper_se),
#                 width = 0.2, linewidth = 1) +
#   labs(title = "Geometric Mean Lake Trout Mass with Standard Error",
#        subtitle = "Back-transformed from log10 scale",
#        x = "Lake", y = "Geometric Mean Mass (g)") +
#   theme_regular(base_size = 10) +
#   theme(legend.position = "none")
# geo_mean_plot

invisible(NULL)


# ---- 9 Four tests, and a permutation test ----------------
# EXAMPLE
#   t.test(y ~ grp, data = my_df, var.equal = TRUE)    # Student
#   t.test(y ~ grp, data = my_df, var.equal = FALSE)   # Welch
#   wilcox.test(y ~ grp, data = my_df)                 # Mann-Whitney
#
#   set.seed(123)
#   small_n <- sum(my_df$grp == "b")
#   my_balanced <- bind_rows(
#     my_df %>% filter(grp == "a") %>% slice_sample(n = small_n),
#     my_df %>% filter(grp == "b"))
#   permTS(y ~ grp, data = my_balanced, alternative = "two.sided",
#          method = "exact.mc", control = permControl(nmc = 10000))
#
# Swap: my_df -> in_df, y -> mass_g (and log_mass for the
#       log t-test), grp -> lake ("a" = "NE 12",
#       "b" = "Island Lake"), my_balanced -> balanced_df.
#       Call the results t_test_result, log_t_test_result,
#       welch_test_result, wilcox_test_result, perm_test_result




invisible(NULL)


# ---- 10 Compare all the results --------------------------
# Written for you: one table and one plot
# >> TURN ON: these lines use in_df (Section 4) and the five test results from Section 9.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# test_results <- data.frame(
#   Test = c("Standard t-test",
#            "Log-transformed t-test",
#            "Welch's t-test",
#            "Mann-Whitney Wilcoxon test",
#            "Permutation test"),
#   Statistic = c(paste("t =", round(t_test_result$statistic, 2)),
#                 paste("t =", round(log_t_test_result$statistic, 2)),
#                 paste("t =", round(welch_test_result$statistic, 2)),
#                 paste("W =", wilcox_test_result$statistic),
#                 "(resampling)"),
#   p_value = c(t_test_result$p.value,
#               log_t_test_result$p.value,
#               welch_test_result$p.value,
#               wilcox_test_result$p.value,
#               perm_test_result$p.value)
# ) %>%
#   mutate(Significant = p_value < 0.05)
# test_results

# combined_plot <- in_df %>%
#   ggplot(aes(x = lake, y = mass_g, fill = lake)) +
#   geom_boxplot(alpha = 0.7, outlier.shape = NA) +
#   geom_jitter(width = 0.2, alpha = 0.5, size = 2) +
#   labs(x = "Lake", y = "Mass (g)") +
#   theme_regular(base_size = 10) +
#   theme(legend.position = "none")
# combined_plot

invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
