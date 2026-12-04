# ==========================================================
# Activity 14 - Two-Way ANOVA Redux
# Name:
# Date:
#
# Save as scripts/14_two_way_anova_redux.R
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
#
# This is a TEMPLATE for any two-factor factorial analysis.
# To reuse it on your own data, change three things:
#   1. the file name in read_csv()
#   2. the response variable
#   3. the two factor names
# Everything after that runs unchanged.
#
# The libraries, the data read and the cell summary are
# written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line.
# ==========================================================

# ---- Libraries ----------------------------------------
library(car)         # Anova()
library(emmeans)     # emmeans(), emmip(), contrast()
library(effectsize)  # eta_squared()
library(performance) # check_model(), check_normality()
library(janitor)     # clean_names()
library(tidyverse)

invisible(NULL)


# ---- 1 The data ---------------------------------------
# clean_names() lower-cases the headers. factor() with an
# explicit levels= puts the levels in the order you want
# them plotted, instead of alphabetical.

cray_df <- read_csv("data/sargent_lodge_crayfish.csv") %>%
  clean_names() %>%
  mutate(range = factor(range, levels = c("Native", "Invasive")),
         lake  = factor(lake,  levels = c("Big", "High", "Papoose")))

head(cray_df)

invisible(NULL)


# ---- 2 Describe the design before modelling -----------
# Cell counts first: are all six cells filled, and are the
# counts proportional to the row and column totals?

cray_df %>%
  count(range, lake) %>%
  pivot_wider(names_from = lake, values_from = n)

# Then n, mean and sd for every cell. The sd column is your
# first look at the equal-variance assumption.

cray_cells <- cray_df %>%
  group_by(range, lake) %>%
  summarise(n    = n(),
            mean = mean(growth_per_day),
            sd   = sd(growth_per_day),
            .groups = "drop")

cray_cells

invisible(NULL)


# ---- 2b Plot the design -------------------------------
# Two plots: the raw data, then the cell means. The second
# one is the interaction plot - non-parallel lines are the
# interaction you are about to test.
#
# EXAMPLE
#   ggplot(my_data, aes(factor_b, y, fill = factor_a)) +
#     geom_boxplot()
#
#   ggplot(my_cells, aes(factor_b, mean, color = factor_a,
#                        group = factor_a)) +
#     geom_line() + geom_point()
#
# Swap: my_data -> cray_df, my_cells -> cray_cells,
#       y -> growth_per_day, factor_a -> range, factor_b -> lake




invisible(NULL)


# ---- 2c Check the design for confounds ----------------
# Anything that varies WITH a factor rather than within it
# cannot be separated from that factor.
#
# EXAMPLE
#   my_data %>% group_by(factor_a) %>%
#     summarise(days = paste(sort(unique(days)), collapse = ", "),
#               mean_temp = mean(avg_temp), n = n())
#
# Swap: my_data -> cray_df, factor_a -> range
#       (days and avg_temp are the real column names)




invisible(NULL)


# ---- 3 Fit the factorial model ------------------------
# Three terms: two main effects and the interaction.
# y ~ a * b is shorthand for y ~ a + b + a:b.
#
# Type III SS require sum-to-zero contrasts, and contrasts
# are fixed when lm() runs. Order is always: SET, FIT, TEST.
# The SET line is written for you:

options(contrasts = c("contr.sum", "contr.poly"))

# EXAMPLE
#   my_model <- lm(y ~ factor_a * factor_b, data = my_data)
#
# Swap: my_model -> cray_model, y -> growth_per_day,
#       factor_a -> range, factor_b -> lake, my_data -> cray_df




invisible(NULL)


# ---- 4 Test the model ---------------------------------
# car::Anova(type = 3) tests each term with the other two
# already in the model - the right test for unbalanced data.
# Read the INTERACTION row first; if it is significant the
# main-effect rows are averages over a changing effect.
# anova() - lower case, base R - is Type I and sequential.
# Run it too and compare.
#
# EXAMPLE
#   Anova(my_model, type = 3)    # Type III
#   anova(my_model)              # Type I, for comparison
#
# Swap: my_model -> cray_model




invisible(NULL)


# ---- 5 emmeans, four ways -----------------------------
# One model, four questions. emmeans works off the model, so
# it corrects for the unbalanced cell sizes.
#
# EXAMPLE
#   emmeans(my_model, ~ factor_a)                  # 1 marginal means
#
#   pairs(emmeans(my_model, ~ factor_a | factor_b)) # 2 a within each b
#
#   pairs(emmeans(my_model, ~ factor_b | factor_a)) # 3 b within each a
#
#   contrast(emmeans(my_model, ~ factor_a * factor_b),   # 4 WHERE the
#            interaction = c("pairwise", "pairwise"))    # interaction is
#
#   emmip(my_model, factor_a ~ factor_b, CIs = TRUE)     # the picture
#
# Swap: my_model -> cray_model, factor_a -> range,
#       factor_b -> lake




invisible(NULL)


# ---- 6 Effect size ------------------------------------
# p tells you whether an effect is detectable; eta-squared
# tells you how much of the variation it accounts for.
#
# EXAMPLE
#   eta_squared(Anova(my_model, type = 3))
#
# Swap: my_model -> cray_model




invisible(NULL)


# ---- 7 Check the assumptions --------------------------
# check_model() to look, the check_*() tests to decide.
#
# EXAMPLE
#   check_model(my_model, check = c("qq", "homogeneity", "outliers"))
#   check_normality(my_model)
#   check_heteroscedasticity(my_model)
#
# Swap: my_model -> cray_model




invisible(NULL)


# ---- 7b Did the violation matter? ---------------------
# Failing an assumption test is not the end of the analysis.
# Refit on a transformed response and see whether any
# CONCLUSION changes. If nothing changes, say so and report
# the model you prefer.
#
# EXAMPLE
#   my_model_log <- lm(log(y) ~ factor_a * factor_b, data = my_data)
#   Anova(my_model_log, type = 3)
#   check_normality(my_model_log)
#   check_heteroscedasticity(my_model_log)
#
# Swap: my_model_log -> cray_model_log, y -> growth_per_day,
#       factor_a -> range, factor_b -> lake, my_data -> cray_df




invisible(NULL)


# ---- 8 The figure -------------------------------------
# Build it from the MODEL's estimated marginal means, not the
# raw cell means - on an unbalanced design they differ.
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
#
# EXAMPLE
#   my_plot <- as.data.frame(emmeans(my_model, ~ factor_a * factor_b)) %>%
#     ggplot(aes(factor_b, emmean, color = factor_a)) +
#     geom_pointrange(aes(ymin = lower.CL, ymax = upper.CL),
#                     position = position_dodge(0.3)) +
#     labs(x = "Factor B", y = "Response (units)", color = "Factor A") +
#     theme_classic(base_size = 12)
#   my_plot
#
#   ggsave("figures/my_figure.pdf", plot = my_plot, width = 7, height = 5)
#
# Swap: my_model -> cray_model, my_plot -> cray_plot,
#       factor_a -> range, factor_b -> lake, real axis labels
#       (Lake, Growth (mm per day), Range), and save as
#       figures/14_crayfish_growth.pdf




invisible(NULL)
