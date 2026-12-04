# ==========================================================
# Activity 01 - Getting Started
# Name:
# Date:
#
# Save as scripts/01_getting_started.R
#
# The libraries and the data read are written for you.
# Sections 1 and 2 (the question, the project folder and
# Excel) have no code.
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

invisible(NULL)


# ---- 1 Today's question ----------------------------------
# No code. Your hypotheses and field plan are on the
# activity page (Q1-Q3).

invisible(NULL)


# ---- 2 Project folder and Excel --------------------------
# No code. Build pine_project/ with data/, scripts/,
# figures/ and output/, and enter your data in Excel
# (Q4-Q7).

invisible(NULL)


# ---- 3 Calculator and storing values ---------------------
# EXAMPLE
#   2 + 2
#   9 / 4
#   2 ^ 3
#   sqrt(81)
#
#   height_cm <- 12        # store a value under a name
#   height_cm              # read it back
#   height_cm * 2          # use it in math
#
# Swap: type 3 + 5, 12 / 7, 2 ^ 10 and sqrt(144).
#       Store 7 as x, read it back, then x * 2.
#       Store 42 as my_number, then my_number * x.
#       Early finishers: x / my_number and my_number %% x




invisible(NULL)


# ---- 4 Comments, functions and vectors -------------------
# EXAMPLE
#   # average of three tree heights, in m
#   heights_m <- c(4, 6, 8)
#   mean(heights_m)
#
#   round(2.71828)              # default: 0 decimal places
#   round(2.71828, 3)           # 3 decimal places
#   round(x = 2.71828, digits = 3)
#
#   colours <- c("red", "blue") # character vector: quotes
#   length(heights_m)           # how many values?
#   class(heights_m)            # what type?
#
# Swap: heights_m -> needle_length (20, 21, 23, 25), then
#       needle_length_mm (same numbers) and side ("n", "s").
#       round() pi to 4 places. Make my_sides ("n", "s")
#       and check its length() and class().
#       Early finishers: sd(needle_length_mm)




invisible(NULL)


# ---- 5 Load the pine needle data -------------------------
pine_df <- read_csv("data/pine_data.csv")

pine_df    # print to console

# EXAMPLE
#   head(my_data)           # first 6 rows
#   dim(my_data)            # (rows, columns)
#   names(my_data)          # column names
#   count(my_data, group)   # rows per group
#
# Swap: my_data -> pine_df, group -> team




invisible(NULL)


# ---- 6 Your first plot -----------------------------------
# EXAMPLE
#   ggplot(my_data, aes(x = group, y = value)) +
#     geom_point()
#
#   ggplot(my_data, aes(x = group, y = value)) +
#     geom_boxplot() +
#     geom_jitter(width = 0.15, alpha = 0.6) +
#     labs(x = "My groups", y = "My value (units)")
#
# Swap: my_data -> pine_df, group -> side,
#       value -> needle_length_mm. Labels: "Sun exposure"
#       and "Needle length (mm)". Then repeat the boxplot
#       with team on the x-axis.




invisible(NULL)


# ---- 7 Save your plot ------------------------------------
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
# EXAMPLE
#   my_plot <- ggplot(my_data, aes(x = group, y = value)) +
#     geom_boxplot()
#
#   ggsave("figures/my_plot.png",
#          plot   = my_plot,
#          width  = 3,
#          height = 3,
#          units  = "in",
#          dpi    = 300)
#
# Swap: my_plot -> needle_plot (the side boxplot with
#       jitter and labels from Section 6), my_plot.png ->
#       needle_length.png. Check your figures/ folder.




invisible(NULL)


# ---- 8 Going further -------------------------------------
# Optional. EXAMPLE
#   ggplot(my_data, aes(x = value, fill = group)) +
#     geom_histogram(binwidth = 2)             # histogram
#   ggplot(my_data, aes(x = value)) +
#     geom_histogram(binwidth = 2) +
#     facet_wrap(~ group)                      # one panel per group
#   ggplot(my_data, aes(x = group, y = value)) +
#     geom_violin(alpha = 0.5)                 # violin
#   my_plot + theme_bw()                       # try a theme
#
# Swap: my_data -> pine_df, value -> needle_length_mm,
#       group -> side (fill and violin) or team (facet),
#       my_plot -> needle_plot. Try theme_bw(),
#       theme_minimal() and theme_classic().




invisible(NULL)
