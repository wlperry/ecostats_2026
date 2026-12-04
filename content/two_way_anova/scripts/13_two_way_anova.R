# ==========================================================
# Activity 13 - Two-Way (Factorial) ANOVA
# Name:
# Date:
#
# Save as scripts/13_two_way_anova.R
#
# The libraries, the data read, the summarise block, the
# balancing (Section 2) and the Section 7 EMM comparison are
# written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. The code for today's data is on the
# activity page.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom). The WRITE-UP is practice for
# the homework, not handed in.
# ==========================================================

# ---- Libraries -------------------------------------------
library(palmerpenguins)
library(car)        # Anova(), leveneTest()
library(emmeans)    # emmeans(), emmip()
library(effectsize) # eta_squared(), omega_squared()
library(broom)      # augment()
library(tidyverse)

invisible(NULL)


# ---- 1 The data ------------------------------------------
# Two factors: species (3 levels) and sex (2 levels). One
# response: body mass. That is a 3 x 2 factorial design.

p_df <- penguins %>%
  select(spp = species, sex, mass_g = body_mass_g) %>%
  drop_na(spp, sex, mass_g)

head(p_df)

p_df %>%
  group_by(spp, sex) %>%
  summarise(
    n = n(),
    mean_mass = mean(mass_g),
    sd_mass = sd(mass_g),
    se_mass = sd_mass / sqrt(n),
    .groups = "drop"
  )

invisible(NULL)


# ---- 2 Count the cells, then force balance ---------------
# A design is BALANCED when every cell has the same n.
# This one is not - so we build a balanced copy by
# subsampling every cell down to the smallest cell.
# Bookkeeping, not statistics, so it is written for you.

p_df %>%
  count(spp, sex) %>%
  pivot_wider(names_from = sex, values_from = n)

min_n <- min(count(p_df, spp, sex)$n)
min_n

set.seed(123)
pb_df <- p_df %>%
  group_by(spp, sex) %>%
  slice_sample(n = min_n) %>%
  ungroup()

pb_df %>%
  count(spp, sex) %>%
  pivot_wider(names_from = sex, values_from = n)

invisible(NULL)


# ---- 3 Fit the balanced factorial model ------------------
# Fit under R's DEFAULT contrasts. Section 6 is where the
# contrast coding starts to matter.
#
# EXAMPLE
#   my_model <- lm(y ~ factor_a * factor_b, data = my_data)
#   summary(my_model)
#   anova(my_model)          # read the interaction row first
#
# Swap: my_model -> pb_model, y -> mass_g,
#       factor_a -> spp, factor_b -> sex, my_data -> pb_df




invisible(NULL)


# ---- 4 Assumptions ---------------------------------------
# EXAMPLE
#   par(mfrow = c(2, 2))
#   plot(my_model)                       # the four-panel plot
#   par(mfrow = c(1, 1))
#
#   my_resid_df <- augment(my_model)     # residuals + fitted
#
#   ggplot(my_resid_df, aes(sample = .resid)) +
#     stat_qq() +
#     stat_qq_line()
#
#   ggplot(my_resid_df, aes(x = .fitted, y = .resid)) +
#     geom_point() +
#     geom_hline(yintercept = 0, linetype = "dashed")
#
#   shapiro.test(residuals(my_model))                  # normality
#   leveneTest(y ~ factor_a * factor_b, data = my_data) # equal variance
#
# Swap: my_model -> pb_model, my_resid_df -> pb_resid_df,
#       y -> mass_g, factor_a -> spp, factor_b -> sex,
#       my_data -> pb_df




invisible(NULL)


# ---- 5 Estimated marginal means and post-hoc -------------
# EXAMPLE
#   a_emm <- emmeans(my_model, ~ factor_a)      # one factor
#   a_emm
#   pairs(a_emm)
#
#   cell_emm <- emmeans(my_model, ~ factor_a * factor_b)   # cells
#   cell_emm
#
#   as.data.frame(cell_emm) %>%                 # EMMs, wide
#     select(factor_a, factor_b, emmean) %>%
#     pivot_wider(names_from = factor_b, values_from = emmean)
#
#   my_data %>%                                 # raw means, wide
#     group_by(factor_a, factor_b) %>%
#     summarise(raw_mean = mean(y), .groups = "drop") %>%
#     pivot_wider(names_from = factor_b, values_from = raw_mean)
#
#   my_cld_df <- multcomp::cld(cell_emm, Letters = letters,
#                              adjust = "sidak") %>%
#     as.data.frame() %>%
#     arrange(factor_a, factor_b)
#   my_cld_df
#
#   emmip(my_model, factor_b ~ factor_a, CIs = TRUE)
#
# Swap: my_model -> pb_model, factor_a -> spp, factor_b -> sex,
#       y -> mass_g, my_data -> pb_df, my_cld_df -> cld_df.
#       Do the a_emm block twice: spp_emm for spp and
#       sex_emm for sex.




invisible(NULL)


# ---- 6 The three sums-of-squares types, balanced ---------
# Type I is sequential, Type II conditions on the other
# main effect, Type III conditions on everything. Type III
# needs orthogonal contrasts, and they are baked in when the
# model is FIT - so set the option, refit, test, put R back.
#
# EXAMPLE
#   anova(my_model)              # Type I
#   Anova(my_model, type = 2)    # Type II
#
#   options(contrasts = c("contr.sum", "contr.poly"))
#   my_model_3 <- lm(y ~ factor_a * factor_b, data = my_data)
#   Anova(my_model_3, type = 3)  # Type III
#   options(contrasts = c("contr.treatment", "contr.poly"))
#
# Swap: my_model -> pb_model, my_model_3 -> pb_model_3,
#       y -> mass_g, factor_a -> spp, factor_b -> sex,
#       my_data -> pb_df




invisible(NULL)


# ---- 7 The same model, unbalanced ------------------------
# The whole point of the day. Same moves as Sections 3, 4
# and 6, but on the full p_df instead of pb_df. No new
# example: copy your own code from those sections and swap.
#
# Swap: pb_model -> pu_model, pb_model_3 -> pu_model_3,
#       pb_df -> p_df. Then summary(pu_model), the three SS
#       types, shapiro.test() and leveneTest().




invisible(NULL)

# The EMM comparison is written for you - it is section 5's
# code with p_df swapped in. Run it and read it.

# >> TURN ON: these lines use pu_model from your code above.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# pu_cell_emm <- emmeans(pu_model, ~ spp * sex)

# as.data.frame(pu_cell_emm) %>%
#   select(spp, sex, emmean) %>%
#   pivot_wider(names_from = sex, values_from = emmean)

# p_df %>%
#   group_by(spp, sex) %>%
#   summarise(raw_mean = mean(mass_g), .groups = "drop") %>%
#   pivot_wider(names_from = sex, values_from = raw_mean)

# emmeans(pu_model, ~ spp)

invisible(NULL)


# ---- 8 Effect size ---------------------------------------
# A p-value says whether. An effect size says how big. The
# lecture built partial eta squared by hand; the package
# takes the Anova() object straight. Use the Type III refit
# (the _3 model), not the default-contrast one.
#
# EXAMPLE
#   eta_squared(Anova(my_model_3, type = 3))
#   omega_squared(Anova(my_model_3, type = 3))
#
#   my_eta <- eta_squared(Anova(my_model_3, type = 3))
#   interpret_eta_squared(my_eta$Eta2_partial, rules = "field2013")
#
# Swap: my_model_3 -> pu_model_3, my_eta -> pu_eta




invisible(NULL)


# ---- 10 The final figure ---------------------------------
# Practice for the homework figure: build it from the EMMs,
# not the raw means. Needs pu_cell_emm from Section 7.
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
#
# EXAMPLE
#   my_pub_df <- as.data.frame(my_cell_emm)
#
#   my_pub_plot <- ggplot(my_pub_df,
#                         aes(x = factor_a, y = emmean,
#                             colour = factor_b, group = factor_b)) +
#     geom_point(size = 3, position = position_dodge(width = 0.3)) +
#     geom_line(position = position_dodge(width = 0.3)) +
#     geom_errorbar(aes(ymin = lower.CL, ymax = upper.CL),
#                   width = 0.1, position = position_dodge(width = 0.3)) +
#     labs(x = "Factor A", y = "Response (units)", colour = "Factor B") +
#     theme_classic(base_size = 12)
#   my_pub_plot
#
#   ggsave("figures/my_interaction.pdf", plot = my_pub_plot,
#          width = 7, height = 5)
#
# Swap: my_cell_emm -> pu_cell_emm, my_pub_df -> pub_df,
#       my_pub_plot -> pub_plot, factor_a -> spp, factor_b -> sex,
#       real axis labels (Species, Body mass (g), Sex), and save
#       as figures/13_penguin_interaction.pdf




invisible(NULL)

# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 4 (Two-Way ANOVA, leaf area) is posted after
# the Redux session - start a new script for it.
# ==========================================================
