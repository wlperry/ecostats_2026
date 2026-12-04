# ==========================================================
# Activity 19 - PCA 1: Introduction to PCA
# Name:
# Date:
#
# Save as scripts/19_pca_1.R
#
# The libraries and data reads are written for you.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_data. Read it, then type the
# real code UNDER it, using today's data. The code is on
# the activity page.
#
# Every PCA today is the same four steps:
#   read + clean_names()  ->  keep the numbers  ->
#   skim() + ggpairs()    ->  prcomp(center, scale.)
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(janitor)      # clean_names()
library(skimr)        # skim()
library(GGally)       # ggpairs()
library(plotly)       # plot_ly() for the 3-D plot
library(tidyverse)

options(scipen = 999)

invisible(NULL)


# ---- 1 The data ------------------------------------------
# Red crabs: Quinn & Keough use the 10 quadrats from site LS
crabs <- read_csv("data/crab_burrows.csv") %>%
  clean_names() %>%
  filter(site == "LS")

# Cobra lilies: 87 plants, 4 sites, 10 traits
darlingtonia <- read_csv("data/darlingtonia.csv") %>%
  clean_names()

invisible(NULL)


# ---- 2 Look at the crabs ---------------------------------
# EXAMPLE
#   my_num <- my_data %>%
#     select(x, y)                 # keep the measurements
#
#   skim(my_num)                   # mean, sd, range of each
#   ggpairs(my_num)                # every pair + correlations
#
# Your turn: totmass and burrows from crabs; call it crab_num




invisible(NULL)


# ---- 3 PCA on the crabs ----------------------------------
# EXAMPLE
#   my_pca <- prcomp(my_num, center = TRUE, scale. = TRUE)
#   summary(my_pca)            # % variance per component
#   my_pca$rotation            # loadings
#   head(my_pca$x)             # scores
#
#   ggplot(as_tibble(my_pca$x), aes(x = PC1, y = PC2)) +
#     geom_point() +
#     coord_equal()            # same scale both axes
#
# Your turn: crab_num; call it crab_pca




invisible(NULL)


# ---- 4 Look at the cobra lilies --------------------------
# EXAMPLE
#   my_num <- my_data %>%
#     select(where(is.numeric))   # every numeric column
#
#   skim(my_num)
#   ggpairs(my_num)
#
# Your turn: darlingtonia; call it darl_numeric




invisible(NULL)


# ---- 5 A 3-D cloud ---------------------------------------
# EXAMPLE
#   plot_ly(my_data, x = ~a, y = ~b, z = ~c,
#           type = "scatter3d", mode = "markers",
#           marker = list(size = 3))
#
#   my3 <- my_data %>% select(a, b, c)
#   my3_pca <- prcomp(my3, center = TRUE, scale. = TRUE)
#   summary(my3_pca)
#   screeplot(my3_pca)
#   biplot(my3_pca)
#
# Your turn: height, mouth_diam and tubemass_g from
# darlingtonia; call them darl3 and darl3_pca




invisible(NULL)


# ---- 6 All ten traits - you write this one ---------------
# No example. Everything you need is in sections 3 and 5.
# PCA on darl_numeric, centered and scaled; summary, scree, biplot.




invisible(NULL)
