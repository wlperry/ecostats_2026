# ==========================================================
# Activity 10 - Correlation and Linear Models
# Name:
# Date:
#
# Save as scripts/10_correlation_linear_models.R
#
# The libraries, the data read and a few longer pieces
# (the normality plots, predict(), the diagnostic plots and
# the final figure) are written for you: run them and read
# them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is. The code
# is on the activity page.
#
# Correlation: plot -> cor.test() -> check normality
# Regression:  lm() -> sums of squares -> check the residuals
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(patchwork)   # (h1 / h2) | (q1 / q2)
library(tidyverse)

source("themes_functions/r_themes_and_functions.R")

# the figures/ folder is where ggsave() saves (Section 8)
dir.create("figures", showWarnings = FALSE)

invisible(NULL)


# ---- 1 The data ------------------------------------------
booby_df <- read_csv("data/booby_aggression.csv")
rope_df  <- read_csv("data/rope_trick.csv")
lion_df  <- read_csv("data/lion_noses.csv")

booby_df

invisible(NULL)


# ---- 2 Correlation ---------------------------------------
# EXAMPLE
#   ggplot(my_data, aes(x = x1, y = y1)) +
#     geom_point()
#   cor(my_data$x1, my_data$y1)              # r
#   cor.test(my_data$x1, my_data$y1)         # r, CI and p
#   r_my <- cor(my_data$x1, my_data$y1)
#   r_my^2                                   # variance shared
#
# Swap: my_data -> booby_df, x1 -> visits_as_nestling,
#       y1 -> future_aggression, r_my -> r_booby




invisible(NULL)


# ---- 3 Correlation assumptions ---------------------------
# EXAMPLE
#   shapiro.test(my_data$x1)
#   shapiro.test(my_data$y1)
#
# Swap: my_data -> booby_df, x1 -> visits_as_nestling,
#       y1 -> future_aggression




# The histograms and QQ plots are written for you
h1 <- ggplot(booby_df, aes(visits_as_nestling)) + geom_histogram(bins = 10)
h2 <- ggplot(booby_df, aes(future_aggression)) + geom_histogram(bins = 10)
q1 <- ggplot(booby_df, aes(sample = visits_as_nestling)) +
  geom_qq() +
  geom_qq_line()
q2 <- ggplot(booby_df, aes(sample = future_aggression)) +
  geom_qq() +
  geom_qq_line()

(h1 / h2) | (q1 / q2)

invisible(NULL)


# ---- 4 When normality fails ------------------------------
# EXAMPLE
#   ggplot(my_data, aes(x1, y1)) +
#     geom_point()
#   shapiro.test(my_data$y1)
#   cor.test(my_data$x1, my_data$y1)                          # Pearson
#   cor.test(my_data$x1, my_data$y1, method = "spearman")     # ranks
#
# Swap: my_data -> rope_df, x1 -> years_since_seen,
#       y1 -> impressiveness




invisible(NULL)


# ---- 5 Fitting a regression ------------------------------
# EXAMPLE
#   my_model <- lm(y1 ~ x1, data = my_data)
#   summary(my_model)
#   ggplot(my_data, aes(x1, y1)) +
#     geom_point() +
#     geom_smooth(method = "lm")
#
# Swap: my_model -> lion_model, my_data -> lion_df,
#       x1 -> proportion_black, y1 -> age_years




# predict() is written for you: a lion with a half-black nose
new_lion <- tibble(proportion_black = 0.50)

# >> TURN ON: these lines use lion_model from Section 5.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# predict(lion_model, new_lion, interval = "confidence")

# predict(lion_model, new_lion, interval = "prediction")

invisible(NULL)


# ---- 6 Sums of squares -----------------------------------
# EXAMPLE
#   fitted_y <- predict(my_model)
#   mean_y   <- mean(my_data$y1)
#   sum((my_data$y1 - mean_y)^2)         # total
#   sum((fitted_y - mean_y)^2)           # regression
#   sum((my_data$y1 - fitted_y)^2)       # residual
#   anova(my_model)
#   summary(my_model)$coefficients[2, 3]^2     # t squared
#
# Swap: my_model -> lion_model, my_data -> lion_df,
#       y1 -> age_years, fitted_y -> fitted_age,
#       mean_y -> mean_age. Save the three sums as
#       ss_total, ss_reg and ss_resid




invisible(NULL)


# ---- 7 Regression assumptions ----------------------------
# EXAMPLE
#   shapiro.test(residuals(my_model))
#
# Swap: my_model -> lion_model

# The four diagnostic plots are written for you
# >> TURN ON: these lines use lion_model from Section 5.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# par(mfrow = c(2, 2))
# plot(lion_model)
# par(mfrow = c(1, 1))




invisible(NULL)


# ---- 8 The final figure ----------------------------------
# Written for you: run it, then open the PDF in figures/
lion_plot <- ggplot(lion_df, aes(proportion_black, age_years)) +
  geom_point(size = 2.5) +
  geom_smooth(method = "lm", colour = "blue")

lion_plot

ggsave(
  "figures/lion_regression.pdf",
  plot   = lion_plot,
  width  = 6,
  height = 4,
  units  = "in"
)

invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 3 (Correlation & Regression) is posted with
# Multiple Regression - start a new script for it.
# ==========================================================
