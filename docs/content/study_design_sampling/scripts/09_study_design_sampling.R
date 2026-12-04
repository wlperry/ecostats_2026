# ==========================================================
# Activity 09 - Study Design and Sampling
# Name:
# Date:
#
# Save as scripts/09_study_design_sampling.R
#
# The libraries, the data read and the final figure are
# written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is. The code is
# on the activity page.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(tidyverse)
library(effectsize)   # cohens_d()

# summary_stats() and theme_regular()
source("themes_functions/r_themes_and_functions.R")

invisible(NULL)


# ---- 1 The data ------------------------------------------
knees_df <- read_csv("data/knees.csv")

knees_df

invisible(NULL)


# ---- 2 Read the design off the data ----------------------
# EXAMPLE
#   count(my_data, group)                     # replicates, balanced?
#
#   my_data %>%
#     group_by(group) %>%
#     reframe(summary_stats(y))               # n, mean, sd, se, CI
#
#   ggplot(my_data, aes(group, y)) +
#     geom_boxplot() +
#     geom_jitter(width = 0.15)
#
# Swap: my_data -> knees_df, group -> treatment, y -> shift_h




invisible(NULL)


# ---- 3 Did the placebo do anything? ----------------------
# EXAMPLE
#   my_data %>%
#     filter(group %in% c("control", "sham")) %>%
#     t.test(y ~ group, data = .)
#
# Swap: my_data -> knees_df, group -> treatment, y -> shift_h,
#       "sham" -> "knee"




invisible(NULL)


# ---- 4 Did the real treatment do anything? ---------------
# EXAMPLE
#   my_data %>%
#     filter(group %in% c("control", "real")) %>%
#     t.test(y ~ group, data = .)
#
#   my_data %>%
#     filter(group %in% c("control", "real")) %>%
#     cohens_d(y ~ group, data = .)           # effect size
#
# Swap: my_data -> knees_df, group -> treatment, y -> shift_h,
#       "real" -> "eyes"




invisible(NULL)


# ---- 5 What the design bought ----------------------------
# EXAMPLE
#   my_data %>%
#     group_by(group) %>%
#     reframe(summary_stats(y)) %>%
#     filter(group == "control") %>%
#     mutate(se_balanced = sd / sqrt(N / k))  # N subjects, k groups
#
# Swap: my_data -> knees_df, group -> treatment, y -> shift_h,
#       N -> 22, k -> 3




invisible(NULL)


# ---- 6 The final figure ----------------------------------
knees_summary <- knees_df %>%
  group_by(treatment) %>%
  reframe(summary_stats(shift_h))

final_plot <- ggplot(knees_summary, aes(treatment, mean)) +
  geom_col(fill = "grey70", width = 0.6) +
  geom_errorbar(aes(ymin = mean - se, ymax = mean + se), width = 0.15) +
  labs(
    title = "Circadian shift by light treatment",
    subtitle = "Mean ± 1 SE; light on the knee behaves like no light at all",
    x = "Light treatment",
    y = "Circadian shift (hours)"
  ) +
  theme_regular(base_size = 12)

final_plot

dir.create("figures", showWarnings = FALSE)

ggsave(
  "figures/knees_figure.pdf",
  plot   = final_plot,
  width  = 6,
  height = 4,
  units  = "in"
)

invisible(NULL)
