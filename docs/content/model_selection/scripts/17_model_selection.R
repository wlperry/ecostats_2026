# ==========================================================
# Activity 17 - Model Selection and AIC
# Name:
# Date:
#
# Save as scripts/17_model_selection.R
#
# The libraries and data read are written for you.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_data. Read it, then type the
# real code UNDER it, using today's data. The code is on
# the activity page.
#
# Every model selection is the same four steps:
#   write the candidate models  ->  fit them on the same rows
#   ->  rank them with aictab()  ->  check the top model
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(AICcmodavg)   # aictab(), AICc()
library(performance)  # check_overdispersion()
library(tidyverse)

options(scipen = 999)

invisible(NULL)


# ---- 1 The data ------------------------------------------
# Gotelli & Ellison: ant species in 22 New England forests
ant_df <- read_csv("data/gotelli_ant_species.csv")

ggplot(ant_df, aes(x = latitude, y = n_ant_species)) +
  geom_point()

ggplot(ant_df, aes(x = elevation_m, y = n_ant_species)) +
  geom_point()

invisible(NULL)


# ---- 2 AIC by hand ---------------------------------------
# EXAMPLE
#   my_model <- glm(count ~ x1 + x2, family = poisson,
#                   data = my_data)
#   LL <- as.numeric(logLik(my_model))     # log-likelihood
#   K  <- attr(logLik(my_model), "df")     # parameters
#   n  <- nrow(my_data)
#   -2 * LL + 2 * K                        # AIC by hand
#   AIC(my_model)                          # should match
#   AICc(my_model)                         # small-sample AIC
#
# Your turn: n_ant_species on latitude + elevation_m;
# call it add_model




invisible(NULL)


# ---- 3 Fit the candidate set and rank it -----------------
# EXAMPLE
#   my_mods <- list(
#     null = glm(count ~ 1,  family = poisson, data = my_data),
#     x1   = glm(count ~ x1, family = poisson, data = my_data)
#   )
#   sapply(my_mods, nobs)                  # same rows?
#   aictab(my_mods, modnames = names(my_mods))
#
# Your turn: the five models in the activity's table;
# call the list ant_mods




invisible(NULL)


# ---- 4 Two close models ----------------------------------
# EXAMPLE
#   logLik(big_model) - logLik(small_model)
#   anova(small_model, big_model, test = "Chisq")
#
# Your turn: ant_mods$additive vs ant_mods$interaction




invisible(NULL)


# ---- 5 Check the top model -------------------------------
# EXAMPLE
#   check_overdispersion(my_model)
#   summary(my_model)
#
# Your turn: the top model from your AICc table




invisible(NULL)


# ---- 6 Report the result (you write this one) ------------




invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 6 (GLM, social spiders) is posted with this
# session - start a new script for it.
# ==========================================================
