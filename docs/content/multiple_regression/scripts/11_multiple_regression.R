# ==========================================================
# Activity 11 - Multiple Regression: Several predictors
# Name:
# Date:
#
# Save as scripts/11_multiple_regression.R
#
# The libraries, the data read, the AIC table and the final
# figure are written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(tidyverse)
library(car)        # avPlots(), vif()
library(sensemakr)  # partial_r2()

source("themes_functions/r_themes_and_functions.R")

options(scipen = 999)

invisible(NULL)


# ---- 1 The data ------------------------------------------
# Loyn (1987): 56 forest patches in Victoria, Australia
bird_df <- read_csv("data/loyn_birds.csv") %>%
  mutate(log_area        = log10(area_ha),
         log_dist        = log10(dist_m),
         log_dist_larger = log10(dist_larger_m))

bird_df

invisible(NULL)


# ---- 2 One predictor at a time ---------------------------
# EXAMPLE
#   summary(lm(y ~ x1, data = my_data))
#   summary(lm(y ~ x2, data = my_data))
#
# Swap: y -> abundance, my_data -> bird_df,
#       x1, x2 -> log_area, grazing, year_isolated
#       (three simple regressions, one line each)




invisible(NULL)


# ---- 3 Two predictors ------------------------------------
# EXAMPLE
#   my_model <- lm(y ~ x1 + x2, data = my_data)
#   summary(my_model)
#   confint(my_model)
#
# Swap: my_model -> reduced_model, y -> abundance,
#       x1 + x2 -> log_area + grazing, my_data -> bird_df




invisible(NULL)


# ---- 4 A partial slope, built by hand --------------------
# EXAMPLE
#   y_resid  <- residuals(lm(y  ~ x2, data = my_data))
#   x1_resid <- residuals(lm(x1 ~ x2, data = my_data))
#   lm(y_resid ~ x1_resid)               # = the x1 slope in my_model
#   avPlots(my_model)                    # partial regression plots
#   partial_r2(my_model)                 # sensemakr: share of the rest
#
# Swap: y_resid -> abund_resid, x1_resid -> area_resid,
#       y -> abundance, x1 -> log_area, x2 -> grazing,
#       my_data -> bird_df, my_model -> reduced_model




invisible(NULL)


# ---- 5 All six at once, and why it changed ---------------
# EXAMPLE
#   my_full <- lm(y ~ x1 + x2 + x3, data = my_data)
#   summary(my_full)
#
#   my_data %>%
#     select(x1, x2, x3) %>%
#     cor() %>%
#     round(2)                           # predictors tangled?
#
#   vif(my_full)                         # > 5-10 = trouble
#
# Swap: my_full -> full_model, y -> abundance,
#       x1 + x2 + x3 -> log_area + log_dist + log_dist_larger +
#                       year_isolated + grazing + altitude_m,
#       select(x1, x2, x3) -> the same six predictors,
#       my_data -> bird_df




invisible(NULL)


# ---- 6 Which model do you keep? --------------------------
# EXAMPLE
#   anova(my_small, my_full)             # did the extras earn anything?
#   partial_r2(my_full)                  # each predictor's share
#
# Swap: my_small -> reduced_model, my_full -> full_model


# Written for you: compare the two models on adjusted R2 and AIC
# >> TURN ON: these lines use full_model and reduced_model from Sections 5 and 6.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# tibble(
#   model  = c("six predictors", "log_area + grazing"),
#   adj_r2 = c(summary(full_model)$adj.r.squared,
#              summary(reduced_model)$adj.r.squared),
#   AIC    = c(AIC(full_model), AIC(reduced_model))
# )

invisible(NULL)


# ---- 7 Check the assumptions -----------------------------
# EXAMPLE
#   par(mfrow = c(2, 2))
#   plot(my_model)                       # the four residual plots
#   par(mfrow = c(1, 1))
#
#   shapiro.test(residuals(my_model))    # normality
#
# Swap: my_model -> reduced_model




invisible(NULL)


# ---- 8 Grazing as a factor -------------------------------
# EXAMPLE
#   my_data <- my_data %>%
#     mutate(my_factor = factor(my_factor))
#   levels(my_data$my_factor)            # R's order = alphabetical
#   summary(lm(y ~ x1 + my_factor, data = my_data))
#
#   my_data <- my_data %>%               # choose the reference level
#     mutate(my_factor = fct_relevel(my_factor, "low", "mid", "high"))
#   levels(my_data$my_factor)
#   my_model2 <- lm(y ~ x1 + my_factor, data = my_data)
#   summary(my_model2)
#
# Swap: my_data -> bird_df, my_factor -> grazing_class,
#       y -> abundance, x1 -> log_area, my_model2 -> grazing_model,
#       "low", "mid", "high" ->
#       "minimal", "light", "moderate", "heavy", "intense"




invisible(NULL)


# ---- 9 The final figure ----------------------------------
# Written for you: run it, read it, save it.
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
final_plot <- ggplot(bird_df, aes(log_area, abundance,
                                  colour = grazing_class)) +
  geom_point(size = 2.5) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Bird abundance rises with patch area and falls under intense grazing",
    subtitle = "56 remnant forest patches, Victoria, Australia (Loyn 1987)",
    x = "log10 patch area (ha)",
    y = "Bird abundance",
    colour = "Grazing"
  ) +
  theme_regular(base_size = 12)

final_plot

ggsave(
  "figures/bird_regression.pdf",
  plot   = final_plot,
  width  = 7,
  height = 4.5,
  units  = "in"
)

invisible(NULL)
