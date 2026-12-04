# ==========================================================
# Activity 04 - Graphing Effectively
# Name:
# Date:
#
# Save as scripts/04_graphing_effectively.R
#
# The libraries, the data read and the bonus colour section
# are written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is.
#
# Every figure is the same recipe:
#   ggplot(df, aes(x = group, y = y)) + a geom + labs() + a theme
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(patchwork)  # + and / to combine plots
library(tidyverse)

invisible(NULL)


# ---- 1 The data ------------------------------------------
pine_df <- read_csv("data/pine_data.csv")

# check the names against the table on the activity page
names(pine_df)

invisible(NULL)


# ---- 2 Boxplot, raw points and labels --------------------
# EXAMPLE
#   my_box_plot <- ggplot(my_data, aes(x = group, y = size, fill = group)) +
#     geom_boxplot(alpha = 0.6, outlier.shape = NA) +
#     labs(title = "Size by Group", x = "Group", y = "Size (mm)",
#          fill = "Group") +
#     theme_minimal() +
#     theme(legend.position = "none")
#   my_box_plot
#
#   # add the raw points on top of the boxes
#   my_jitter_plot <- my_box_plot +
#     geom_point(position = position_jitter(width = 0.15),
#                alpha = 0.6, size = 2)
#   my_jitter_plot
#
#   # change the words with a second labs()
#   my_labeled_plot <- my_box_plot +
#     labs(title = "A new title", subtitle = "A subtitle",
#          caption = "Data: my_data.csv")
#   my_labeled_plot
#
# Swap: my_data -> pine_df, group -> side, size -> needle_length_mm,
#       my_box_plot -> pine_box_plot, my_jitter_plot -> pine_jitter_plot,
#       my_labeled_plot -> pine_labeled_plot; write your own labels




invisible(NULL)


# ---- 3 Axis limits ---------------------------------------
# EXAMPLE
#   # zoom the y-axis without dropping any data
#   my_limits_plot <- my_box_plot + coord_cartesian(ylim = c(0, 30))
#   my_limits_plot
#
#   # two continuous variables, both axes set on purpose
#   my_scatter_plot <- ggplot(my_data, aes(x = size, y = mass, color = group)) +
#     geom_point(alpha = 0.6, size = 2) +
#     labs(x = "Size (mm)", y = "Mass (g)", color = "Group") +
#     coord_cartesian(xlim = c(0, 30), ylim = c(0, 5)) +
#     theme_minimal()
#   my_scatter_plot
#
# Swap: my_data -> pine_df, group -> side, size -> needle_length_mm,
#       mass -> needle_width_mm, my_limits_plot -> pine_limits_plot,
#       my_scatter_plot -> pine_scatter_plot; limits: y c(0, 25) for
#       length, x c(5, 25) and y c(0.4, 1.8) for the scatter




invisible(NULL)


# ---- 4 Colour and distributions --------------------------
# EXAMPLE
#   # map a third variable to colour INSIDE aes()
#   my_team_plot <- ggplot(my_data, aes(x = group, y = size, color = crew)) +
#     geom_point(position = position_jitter(width = 0.15),
#                size = 2.5, alpha = 0.8) +
#     labs(x = "Group", y = "Size (mm)", color = "Crew") +
#     theme_minimal()
#   my_team_plot
#
#   # a histogram, then density curves split by group
#   ggplot(my_data, aes(x = size)) +
#     geom_histogram(binwidth = 2, fill = "darkblue", color = "white") +
#     labs(x = "Size (mm)", y = "Count") +
#     theme_minimal()
#
#   ggplot(my_data, aes(x = size, fill = group)) +
#     geom_density(alpha = 0.5) +
#     labs(x = "Size (mm)", y = "Density", fill = "Group") +
#     theme_minimal()
#
# Swap: my_data -> pine_df, group -> side, size -> needle_length_mm,
#       crew -> team, my_team_plot -> pine_team_plot




invisible(NULL)


# ---- 5 Mean and SE, and facets ---------------------------
# EXAMPLE
#   my_mean_se_plot <- ggplot(my_data, aes(x = group, y = size, color = group)) +
#     geom_point(position = position_jitter(width = 0.15),
#                alpha = 0.3, size = 2) +
#     stat_summary(fun = mean, geom = "point", size = 4) +
#     stat_summary(fun.data = mean_se, geom = "errorbar", width = 0.15) +
#     labs(x = "Group", y = "Size (mm)") +
#     theme_minimal() +
#     theme(legend.position = "none")
#   my_mean_se_plot
#
#   # one panel per crew
#   my_facet_plot <- my_box_plot + facet_wrap(~crew)
#   my_facet_plot
#
# Swap: my_data -> pine_df, group -> side, size -> needle_length_mm,
#       crew -> team, my_mean_se_plot -> pine_mean_se_plot,
#       my_facet_plot -> pine_facet_plot, my_box_plot -> pine_box_plot




invisible(NULL)


# ---- 6 Themes --------------------------------------------
# EXAMPLE
#   # the built-in themes, one at a time
#   my_jitter_plot + theme_bw()
#   my_jitter_plot + theme_classic()
#   my_jitter_plot + theme_minimal()
#
#   # your own themes file (saved in the project folder)
#   source("my_themes.R")
#   my_theme_plot <- ggplot(my_data, aes(x = group, y = size, fill = group)) +
#     geom_boxplot(alpha = 0.6, outlier.shape = NA) +
#     labs(x = "Group", y = "Size (mm)") +
#     coord_cartesian(ylim = c(0, 30)) +
#     theme_small() +
#     theme(legend.position = "none")
#   my_theme_plot
#
# Swap: my_jitter_plot -> pine_jitter_plot, my_themes.R ->
#       r_themes_for_3_sizes.R, my_data -> pine_df, group -> side,
#       size -> needle_length_mm, my_theme_plot -> pine_theme_plot;
#       y limits c(0, 25)




invisible(NULL)


# ---- 7 Many plots on one page ----------------------------
# EXAMPLE
#   my_plot_a + my_plot_b                   # side by side
#   my_plot_a / my_plot_b                   # stacked
#
#   # two on top, one across the bottom, tagged A, B, C
#   my_combined_plot <- (my_plot_a + my_plot_b) / my_plot_c +
#     plot_annotation(tag_levels = "A")
#   my_combined_plot
#
# Swap: my_plot_a -> pine_jitter_plot, my_plot_b -> pine_mean_se_plot,
#       my_plot_c -> pine_scatter_plot, my_combined_plot -> combined_plot




invisible(NULL)


# ---- 8 Save your figures ---------------------------------
# EXAMPLE
#   dir.create("figures", showWarnings = FALSE)   # make the folder
#
#   ggsave("figures/my_figure.png", plot = my_theme_plot,
#          width = 3, height = 3, units = "in", dpi = 300)
#
#   ggsave("figures/my_combined.png", plot = my_combined_plot,
#          width = 7, height = 6, units = "in", dpi = 300)
#
# Swap: my_figure.png -> pine_needle_boxplot.png,
#       my_theme_plot -> pine_theme_plot,
#       my_combined.png -> pine_needle_combined.png,
#       my_combined_plot -> combined_plot




invisible(NULL)


# ---- 9 Bonus: choose your own colours --------------------
ggplot(pine_df, aes(x = side, y = needle_length_mm, color = side)) +
  geom_point(position = position_jitter(width = 0.15), size = 2.5) +
  stat_summary(fun = mean, geom = "point", size = 4, color = "black") +
  scale_color_manual(
    name   = "Side of tree",
    labels = c(shady = "Shady side", sunny = "Sunny side"),
    values = c(shady = "#2c7fb8", sunny = "#d95f0e")
  ) +
  labs(x = "Side of tree", y = "Needle length (mm)") +
  theme_minimal()

ggplot(pine_df, aes(x = side, y = needle_length_mm, fill = side)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA) +
  scale_fill_manual(
    name   = "Side of tree",
    labels = c(shady = "Shady side", sunny = "Sunny side"),
    values = c(shady = "#2c7fb8", sunny = "#d95f0e")
  ) +
  labs(x = "Side of tree", y = "Needle length (mm)") +
  theme_minimal()

invisible(NULL)
