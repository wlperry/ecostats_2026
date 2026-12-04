# ==========================================================
# Activity 18 - Linear Mixed Models
# Name:
# Date:
#
# Save as scripts/18_linear_mixed_models.R
#
# The libraries, the data reads and the plots in Sections
# 9-10 are written for you: run them and read them.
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
# Sections 9-10 are two more designs.
# ==========================================================

# ---- Libraries -------------------------------------------
library(janitor)
library(car)          # Anova()
library(lme4)         # lmer()
library(lmerTest)     # df and p-values for lmer
library(emmeans)
library(performance)  # icc()
library(DHARMa)
library(tidyverse)

options(scipen = 999)
options(contrasts = c("contr.sum", "contr.poly"))  # for Anova(type = 3)

invisible(NULL)


# ---- 1 The sea urchin data -------------------------------
# 16 patches of reef got one urchin-density treatment each;
# 5 quadrats scored inside every patch.
#
# The recode is written for you. NOTE: the file's dens_33 /
# dens_66 labels are the reverse of the book's percentages,
# verified against Quinn & Keough Table 9.1.

u_df <- read_csv("data/andrew.csv") %>%
  clean_names() %>%
  mutate(
    treat = case_when(
      treat == "removal" ~ "0%",
      treat == "dens_66" ~ "33%",
      treat == "dens_33" ~ "66%",
      treat == "control" ~ "100%"
    ),
    treat = factor(treat, levels = c("0%", "33%", "66%", "100%")),
    patch = as_factor(patch)
  )

head(u_df)

invisible(NULL)


# ---- 2 Fit the mixed model -------------------------------
# (1 | patch) = a random intercept: each patch gets its own
# baseline algae cover.
#
# EXAMPLE
#   my_model <- lmer(y ~ treatment + (1 | group), data = my_data,
#                    control = lmerControl(calc.derivs = FALSE))
#   summary(my_model)
#
# Swap: my_model -> mixed_model, y -> algae, treatment -> treat,
#       group -> patch, my_data -> u_df




invisible(NULL)


# ---- 3 The ICC -------------------------------------------
# ICC = patch variance / (patch variance + residual variance)
# R2: how much of the variation each part explains.
#   Marginal R2    = fixed effects only (treat)
#   Conditional R2 = fixed + random effects (treat + patch)
#
# EXAMPLE
#   icc(my_model)
#   r2(my_model)
#
# Swap: my_model -> mixed_model




invisible(NULL)


# ---- 4 Test the treatment --------------------------------
# EXAMPLE
#   Anova(my_model, type = 3, test.statistic = "F")
#   Anova(my_model, type = 3, test.statistic = "Chisq")
#
# Swap: my_model -> mixed_model




invisible(NULL)


# ---- 5 Treatment means -----------------------------------
# EXAMPLE
#   my_emm <- emmeans(my_model, ~ treatment)
#   my_emm
#   pairs(my_emm, adjust = "sidak")
#
# Swap: my_emm -> emm, my_model -> mixed_model,
#       treatment -> treat




invisible(NULL)


# ---- 6 Diagnostics ---------------------------------------
# EXAMPLE
#   set.seed(123)
#   my_sim <- simulateResiduals(my_model, plot = FALSE)
#   plotQQunif(my_sim)
#   plotResiduals(my_sim)
#
# Swap: my_sim -> sim_mixed, my_model -> mixed_model




invisible(NULL)


# ---- 8 The final figure ----------------------------------
# Practice for the homework figure. Show BOTH levels of
# variation: the treatment means with their 95% intervals,
# and the patch means behind them.
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
#
# EXAMPLE
#   my_emm_df <- as_tibble(my_emm)
#
#   my_group_means <- my_data %>%
#     group_by(treatment, group) %>%
#     summarise(y = mean(y), .groups = "drop")
#
#   my_plot <- ggplot() +
#     geom_jitter(data = my_group_means, aes(treatment, y),
#                 width = 0.1, alpha = 0.5) +
#     geom_pointrange(data = my_emm_df,
#                     aes(treatment, emmean,
#                         ymin = lower.CL, ymax = upper.CL),
#                     size = 0.8) +
#     labs(x = "Treatment", y = "Response (units)") +
#     theme_classic(base_size = 12)
#   my_plot
#
#   ggsave("figures/my_figure.pdf", plot = my_plot, width = 7, height = 5)
#
# Swap: my_emm -> emm, my_emm_df -> emm_df, my_data -> u_df,
#       my_group_means -> patch_means, my_plot -> urchin_plot,
#       treatment -> treat, group -> patch, y -> algae,
#       real axis labels (Urchin density, Algal cover (%)),
#       and save as figures/18_urchin_mixed.pdf




invisible(NULL)

# ==========================================================
# TWO MORE DESIGNS - after lecture Part 6. Not graded.
#
# The data prep and the plots are written for you.
# The models follow the same EXAMPLE + Swap pattern.
# ==========================================================

# ---- 9 Animals through time - chick growth ---------------
# ChickWeight ships with R: 50 chicks, 4 diets, each chick
# weighed up to 12 times over 21 days.

ck_df <- as_tibble(ChickWeight) %>%
  clean_names() %>%
  mutate(chick = factor(chick, ordered = FALSE))

ggplot(ck_df, aes(x = time, y = weight, group = chick)) +
  geom_line() +
  facet_wrap(~ diet)

invisible(NULL)

# EXAMPLE - the same model three ways
#   my_lm <- lm(y ~ x * treatment, data = my_data)          # no subject
#   my_ri <- lmer(y ~ x * treatment + (1 | subject),        # random intercept
#                 data = my_data)
#   my_rs <- lmer(y ~ x * treatment + (1 + x | subject),    # random slope
#                 data = my_data)
#
#   Anova(my_lm, type = 3)
#   anova(my_ri)
#   anova(my_rs)
#
#   VarCorr(my_rs)                               # the variance parts
#   emtrends(my_rs, ~ treatment, var = "x")      # slope per treatment
#
# Swap: my_lm -> ck_lm, my_ri -> ck_ri, my_rs -> ck_rs,
#       y -> weight, x -> time, treatment -> diet,
#       subject -> chick, my_data -> ck_df




invisible(NULL)


# ---- 10 A treatment blocked by stream --------------------
# SIMULATED data. 3 streams; in each a reference reach, a
# crack willow reach, and a reach where willow was removed.
# 15 samples per reach. Built-in truth: willow = 30% fewer.

w_df <- read_csv("data/willow_streams_simulated.csv") %>%
  mutate(
    reach = factor(reach, levels = c("reference", "willow", "removed")),
    stream = factor(stream),
    log_insects = log(insects)
  )

w_means <- w_df %>%
  group_by(stream, reach) %>%
  summarise(log_insects = mean(log_insects), .groups = "drop")

ggplot(w_df, aes(x = reach, y = log_insects)) +
  geom_point() +
  geom_line(data = w_means, aes(group = stream)) +
  facet_wrap(~ stream)

invisible(NULL)

# EXAMPLE - the wrong way, then the right way
#   my_naive <- lm(y ~ treatment, data = my_data)
#   my_mixed <- lmer(y ~ treatment + (1 | block) + (1 | block:treatment),
#                    data = my_data,
#                    control = lmerControl(calc.derivs = FALSE))
#   anova(my_naive)
#   anova(my_mixed)
#
# Swap: my_naive -> w_naive, my_mixed -> w_mixed,
#       y -> log_insects, treatment -> reach, block -> stream,
#       my_data -> w_df




invisible(NULL)


# ---- 11 Counts with random effects - grouse ticks ---------
# lme4::grouseticks ships with lme4: ticks on 403 red grouse
# chicks, in 118 broods at 63 locations, 1995-1997.

tick_df <- lme4::grouseticks %>%
  as_tibble() %>%
  clean_names() %>%
  mutate(height_10 = (height - mean(height)) / 10)   # 10 m steps, centred

# EXAMPLE - Poisson GLM, then the same with random effects
#   my_glm <- glm(count ~ x1 + x2, family = poisson, data = my_data)
#   check_overdispersion(my_glm)
#
#   my_glmm <- glmer(count ~ x1 + x2 + (1 | group1) + (1 | group2),
#                    family = poisson, data = my_data)
#   check_overdispersion(my_glmm)
#
#   summary(my_glm)$coefficients["x2", ]     # compare the slope
#   summary(my_glmm)$coefficients["x2", ]
#
# Swap: my_glm -> tick_glm, my_glmm -> tick_glmm,
#       count -> ticks, x1 -> year, x2 -> height_10,
#       group1 -> location, group2 -> brood, my_data -> tick_df




invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 7 (Linear Mixed Models, crayfish) is a separate
# worksheet - start a new script for it.
# ==========================================================
