# ==========================================================
# Activity 12 - Analysis of Variance: does a big claw act as a radiator?
# Name:
# Date:
#
# Save as scripts/12_analysis_of_variance.R
#
# The libraries, the data read, the sums of squares (Section 3)
# and the final figure (Section 8) are written for you: run
# them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is. The code
# is on the activity page.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(tidyverse)
library(car)       # leveneTest()
library(emmeans)   # emmeans(), pairs()
# multcomp is used as multcomp::cld(); do NOT library() it
# (it masks dplyr::select())

source("themes_functions/r_themes_and_functions.R")

# the figures/ folder is where ggsave() saves (Section 8)
dir.create("figures", showWarnings = FALSE)

invisible(NULL)


# ---- 1 The data ------------------------------------------
crab_df <- read_csv("data/fiddler_crabs.csv") %>%
  mutate(crab_type = factor(crab_type))

count(crab_df, crab_type)

invisible(NULL)


# ---- 2 Look before you test ------------------------------
# EXAMPLE
#   ggplot(my_data, aes(group, y)) +
#     geom_boxplot() +
#     geom_jitter(width = 0.15, alpha = 0.5)
#
# Swap: my_data -> crab_df, group -> crab_type, y -> body_temp_c




invisible(NULL)


# ---- 3 Build the sums of squares -------------------------
# Written for you: run it and read it
grand_mean <- mean(crab_df$body_temp_c)

crab_parts <- crab_df %>%
  group_by(crab_type) %>%
  mutate(group_mean = mean(body_temp_c)) %>%
  ungroup()

ss_total  <- sum((crab_parts$body_temp_c - grand_mean)^2)
ss_among  <- sum((crab_parts$group_mean  - grand_mean)^2)
ss_within <- sum((crab_parts$body_temp_c - crab_parts$group_mean)^2)

c(total = ss_total, among = ss_among, within = ss_within)

ss_among + ss_within

invisible(NULL)


# ---- 4 The ANOVA -----------------------------------------
# EXAMPLE
#   my_model <- lm(y ~ group, data = my_data)
#   summary(my_model)               # coefficients, R squared
#   anova(my_model)                 # the F test
#
# Swap: my_model -> crab_model, y -> body_temp_c,
#       group -> crab_type, my_data -> crab_df




invisible(NULL)


# ---- 5 Check the assumptions -----------------------------
# EXAMPLE
#   par(mfrow = c(2, 2))
#   plot(my_model)                  # four residual plots
#   par(mfrow = c(1, 1))
#
#   shapiro.test(residuals(my_model))              # normality
#   leveneTest(y ~ group, data = my_data)          # equal variance
#
# Swap: my_model -> crab_model, y -> body_temp_c,
#       group -> crab_type, my_data -> crab_df




invisible(NULL)


# ---- 6 Set the reference level ---------------------------
# EXAMPLE
#   levels(my_data$group)                          # R's order
#   summary(my_model)$coefficients
#
#   my_data <- my_data %>%
#     mutate(group = fct_relevel(group, "control"))   # control first
#   my_model <- lm(y ~ group, data = my_data)         # refit
#   summary(my_model)$coefficients
#   anova(my_model)
#
# Swap: my_data -> crab_df, my_model -> crab_model,
#       group -> crab_type, y -> body_temp_c,
#       "control" -> "intact male"




invisible(NULL)


# ---- 7 Which groups actually differ? ---------------------
# EXAMPLE
#   TukeyHSD(aov(my_model))                        # Tukey, base R
#
#   my_emm <- emmeans(my_model, ~ group)           # group means
#   my_emm
#   pairs(my_emm, adjust = "tukey")                # the contrasts
#
#   multcomp::cld(my_emm, Letters = letters, adjust = "tukey")
#
# Swap: my_model -> crab_model, my_emm -> crab_emm,
#       group -> crab_type




invisible(NULL)


# ---- 8 The final figure ----------------------------------
# Written for you: run it, read it, save it
crab_summary <- crab_df %>%
  group_by(crab_type) %>%
  reframe(summary_stats(body_temp_c))

final_plot <- ggplot(crab_summary, aes(crab_type, mean)) +
  geom_col(fill = "grey70", width = 0.6) +
  geom_errorbar(aes(ymin = mean - se, ymax = mean + se), width = 0.15) +
  labs(
    title = "Female fiddler crabs run warmer than males",
    subtitle = "Mean +/- 1 SE; removing the major claw did not raise male temperature",
    x = "Crab type",
    y = "Body temperature above ambient (C)"
  ) +
  theme_regular(base_size = 12)

final_plot

ggsave(
  "figures/crab_anova.pdf",
  plot   = final_plot,
  width  = 7,
  height = 4.5,
  units  = "in"
)

invisible(NULL)
