# ==========================================================
# Activity 8 - Power and Type I & II Error
# Name:
# Date:
#
# Save as scripts/08_power_and_error.R
#
# The libraries, the data read and the tools script are
# written for you. Section 2 has no code: it is for talking.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is.
#
# The power recipe: give R all but one, and it solves for
# the blank (n, d, power, or sig.level).
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(effectsize)   # cohens_d()
library(pwr)          # pwr.t.test(), pwr.t2n.test(), cohen.ES()
library(tidyverse)

options(scipen = 999)

# summary_stats() lives in the tools script
source("themes_functions/r_themes_and_functions.R")

invisible(NULL)


# ---- 1 The data ------------------------------------------
# Written for you: pine needles (4 teams x sunny/shady)
pine_df <- read_csv("data/pine_data.csv")

# one mean per team per side: the tree is the replicate, not the needle
p_df <- pine_df %>%
  group_by(team, side) %>%
  summarise(needle_length_mm = mean(needle_length_mm, na.rm = TRUE),
            .groups = "drop")

# the same means, one row per team (for the paired d)
p_wide_df <- p_df %>%
  pivot_wider(names_from = side, values_from = needle_length_mm)

# Written for you: horned lizards, living vs killed by shrikes
lizard_df <- read_csv("data/horned_lizards.csv") %>%
  filter(!is.na(squamosal_horn_length_mm))

p_df
lizard_df

invisible(NULL)


# ---- 2 Two ways to be wrong, and what power is ------------
# No code in this section: it is for talking.
# Do Q1 and Q2 on the activity page.

invisible(NULL)


# ---- 3 Effect size: Cohen's d ----------------------------
# EXAMPLE
#   cohen.ES(test = "t", size = "medium")$effect.size  # 0.2 / 0.5 / 0.8
#
#   my_d <- cohens_d(my_y ~ my_group, data = my_df)    # unpaired
#   my_d
#
#   my_paired <- cohens_d(my_wide$a, my_wide$b, paired = TRUE)
#   my_paired
#
# Swap: size -> "small", then "medium", then "large"
#       my_d -> d_unpaired, my_y -> needle_length_mm,
#       my_group -> side, my_df -> p_df
#       my_paired -> d_paired, my_wide -> p_wide_df,
#       a -> shady, b -> sunny
#       and once more for the lizards:
#       my_d -> d_lizard, my_y -> squamosal_horn_length_mm,
#       my_group -> survival, my_df -> lizard_df




invisible(NULL)


# ---- 4 A priori power ------------------------------------
# EXAMPLE
#   pwr.t.test(d = my_d$Cohens_d, power = 0.80,
#              sig.level = 0.05, type = "two.sample")   # -> n per group
#
#   pwr.t.test(d = 0.3, power = 0.80,
#              sig.level = 0.05, type = "two.sample")   # a guessed d
#
# Swap: my_d -> d_unpaired
#       then type the second call with d = 0.5 (a medium effect)




invisible(NULL)


# ---- 5 Unequal group sizes -------------------------------
# EXAMPLE
#   pwr.t2n.test(n1 = sum(my_df$my_group == "a"),
#                n2 = sum(my_df$my_group == "b"),
#                d = my_d$Cohens_d, sig.level = 0.05)   # -> power
#
# Swap: my_df -> lizard_df, my_group -> survival,
#       "a" -> "living", "b" -> "killed", my_d -> d_lizard




invisible(NULL)


# ---- 6 Retrospective power -------------------------------
# EXAMPLE
#   pwr.t.test(n = 5, d = my_d$Cohens_d,
#              sig.level = 0.05, type = "two.sample")   # -> power
#
#   pwr.t.test(n = 5, d = my_paired$Cohens_d,
#              sig.level = 0.05, type = "paired")       # -> power
#
# Swap: n = 5 -> n = 4, my_d -> d_unpaired, my_paired -> d_paired




invisible(NULL)


# ---- 7 Pairing buys you power ----------------------------
# EXAMPLE
#   pwr.t.test(d = my_paired$Cohens_d, power = 0.80,
#              sig.level = 0.05, type = "paired")       # -> n (pairs)
#
# Swap: my_paired -> d_paired
#
# Then fill in the table in Q9 from Sections 4, 6 and 7.




invisible(NULL)


# ---- 8 Error bars: SD, SE and CI -------------------------
# EXAMPLE
#   my_df %>%
#     group_by(my_group) %>%
#     reframe(summary_stats(my_y))
#
# Swap: my_df -> lizard_df, my_group -> survival,
#       my_y -> squamosal_horn_length_mm




invisible(NULL)


# ---- 9 Pseudoreplication ---------------------------------
# EXAMPLE
#   pwr.t.test(n = 20, d = my_d$Cohens_d,
#              sig.level = 0.05, type = "two.sample")   # a wrong n
#
# Swap: n = 20 -> n = 32 (needles per side, not trees),
#       my_d -> d_unpaired
#
# Compare it with your power at n = 4 in Section 6.




invisible(NULL)
