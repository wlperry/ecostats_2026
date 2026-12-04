# ==========================================================
# Activity 02 - Wrangling Your Data
# Name:
# Date:
#
# Save as scripts/02_wrangling_data.R
#
# The libraries, the data read and the full pipeline
# (Section 7) are written for you: run them and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is. The code
# is on the activity page.
#
# Every wrangling verb takes a data frame and returns one:
#   filter() rows -> select() columns -> mutate() new columns
#   -> arrange() sort -> write_csv() save
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(readxl)   # read_excel()
library(tidyverse)

# the output/ folder is where write_csv() saves (Section 9)
dir.create("output", showWarnings = FALSE)

invisible(NULL)


# ---- 1 The data ------------------------------------------
pine_csv_df   <- read_csv("data/pine_data.csv")
pine_excel_df <- read_excel("data/pine_data.xlsx")

invisible(NULL)


# ---- 2 filter(): picking rows ----------------------------
# EXAMPLE
#   my_data %>% filter(group == "a")              # one value
#   my_data %>% filter(x > 10)                    # a cutoff
#   my_data %>% filter(group == "a", x > 10)      # AND: both true
#
# Swap: my_data -> pine_csv_df, group -> side, "a" -> "shady",
#       x -> needle_length_mm. Then: sunny needles longer than 15 mm




invisible(NULL)


# ---- 3 filter(): OR, %in%, missing values ----------------
# EXAMPLE
#   my_data %>% filter(group == "a" | x > 18)      # OR
#   my_data %>% filter(name %in% c("p", "q"))     # one of several
#   my_data %>% filter(name == "p" | name == "q") # same, longer
#
#   my_tbl <- tibble(id = c("A", "B", "C"), n = c(12, NA, 8))
#   my_tbl %>% filter(is.na(n))                   # the missing ones
#   my_tbl %>% filter(!is.na(n))                  # drop them
#
# Swap: my_data -> pine_csv_df, group -> side, x -> needle_length_mm,
#       name -> team, "p"/"q" -> "botany"/"waterbugs", my_tbl -> survey_df,
#       id -> site, n -> count. Then: sunny AND longer than 14 mm




invisible(NULL)


# ---- 4 select() and arrange() ----------------------------
# EXAMPLE
#   my_data %>% select(x, group)                  # keep these
#   my_data %>% select(-id)                       # drop this one
#   my_data %>% arrange(x)                        # smallest first
#   my_data %>% arrange(desc(x))                  # largest first
#   my_data %>% arrange(group, desc(x))           # by group, then x
#
# Swap: my_data -> pine_csv_df, x -> needle_length_mm, group -> side,
#       id -> source_file. Then: drop replicate; sort by side then
#       longest to shortest




invisible(NULL)


# ---- 5 mutate(): new and changed columns -----------------
# EXAMPLE
#   my_data %>% mutate(x_cm = x / 10)             # unit change
#   my_data %>% mutate(log_x = log(x))            # log transform
#   my_data %>% mutate(size = if_else(x > 15, "big", "small"))
#
# Swap: my_data -> pine_csv_df, x -> needle_length_mm. Then: size_class,
#       "long" above 15 mm, otherwise "short"




invisible(NULL)


# ---- 6 case_when(): recoding and binning -----------------
# EXAMPLE
#   my_data %>%
#     mutate(
#       size = case_when(
#         x < 13 ~ "small",
#         x < 16 ~ "medium",
#         TRUE   ~ "large"             # catch-all: everything else
#       )
#     ) %>%
#     count(size)
#
#   my_data %>%
#     mutate(code = case_when(name == "p" ~ "PPP",
#                             name == "q" ~ "QQQ",
#                             TRUE        ~ "UNK")) %>%
#     distinct(name, code)
#
# Swap: my_data -> pine_csv_df, x -> needle_length_mm, size -> size_class,
#       name -> team. Then: your own two cutoffs; team_code with
#       botany BOT, grace_jace GRJ, one ONE, waterbugs WBG




invisible(NULL)


# ---- 7 The full pipeline ---------------------------------
pine_wrangled_df <- pine_csv_df %>%
  filter(needle_length_mm > 0) %>%
  select(team, side, needle_length_mm, needle_width_mm) %>%
  mutate(
    needle_length_cm = needle_length_mm / 10,
    log_length = log(needle_length_mm),
    size_class = case_when(
      needle_length_mm < 13 ~ "short",
      needle_length_mm < 16 ~ "medium",
      TRUE                  ~ "long"
    )
  ) %>%
  arrange(side, desc(needle_length_mm))

head(pine_wrangled_df)

invisible(NULL)


# ---- 8 Finding duplicate rows ----------------------------
# EXAMPLE
#   my_check_df <- read_csv("data/my_file.csv")
#
#   nrow(my_check_df)                             # all rows
#   n_distinct(my_check_df)                       # unique rows
#   my_check_df %>% filter(duplicated(my_check_df))   # the repeats
#   my_clean_df <- my_check_df %>% distinct()     # drop them
#   nrow(my_clean_df)
#
# Swap: my_check_df -> needle_check_df, my_clean_df -> needle_clean_df,
#       my_file.csv -> pine_needles_error.csv




invisible(NULL)


# ---- 9 Saving your work with write_csv() -----------------
# EXAMPLE
#   my_out_df <- my_data %>%
#     select(id, group, x)                        # keep what matters
#
#   write_csv(my_out_df, "output/my_result.csv")  # never into data/
#
# Swap: my_out_df -> pine_out_df, my_data -> pine_wrangled_df,
#       id, group, x -> team, side, needle_length_mm, needle_width_mm,
#       my_result.csv -> pine_data_wrangled.csv. Then: save
#       needle_clean_df to output/pine_needles_cleaned.csv




invisible(NULL)


# ==========================================================
# Run the whole script top to bottom with
# Ctrl/Cmd + Shift + Enter. It must run clean.
#
# Homework 1 (Intro to R & Wrangling, Arctic grayling) is
# posted with this session - start a new script for it.
# ==========================================================
