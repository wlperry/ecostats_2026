# ==========================================================
# EcoStats: install every R package the course uses.
#
# Run this ONCE, before the first class:
#   source("setup_env.R")
# It only installs what you are missing, so it is safe to run again.
# ==========================================================

cran_packages <- c(
  # data, plots, project
  "tidyverse", "here", "janitor", "readxl", "skimr", "patchwork",
  "ggrepel", "gridExtra", "ragg", "palmerpenguins", "plotly", "GGally",
  # models and tests
  "car", "afex", "lme4", "lmerTest", "glmmTMB", "emmeans", "multcomp",
  "multcompView", "effectsize", "performance", "parameters", "DHARMa",
  "ggeffects", "broom", "broom.mixed", "lmtest", "MASS", "pscl",
  "ResourceSelection", "interactions", "FSA", "perm", "pwr",
  "sensemakr", "AICcmodavg", "MuMIn", "corrplot", "ggfortify",
  # multivariate
  "vegan", "FactoMineR", "factoextra", "psych",
  # used in the vignettes
  "ggridges", "nycflights13", "writexl", "pbkrtest",
  # documents
  "rmarkdown", "knitr", "quarto", "remotes"
)

missing <- setdiff(cran_packages, rownames(installed.packages()))
if (length(missing) > 0) install.packages(missing)

# Two packages are not on CRAN for current R: install them from GitHub.
if (!requireNamespace("pairwiseAdonis", quietly = TRUE)) {
  remotes::install_github("pmartinezarbizu/pairwiseAdonis/pairwiseAdonis")
}
if (!requireNamespace("PCAtest", quietly = TRUE)) {
  remotes::install_github("arleyc/PCAtest")
}

# Report anything that is still missing.
still_missing <- setdiff(c(cran_packages, "pairwiseAdonis", "PCAtest"),
                         rownames(installed.packages()))
if (length(still_missing) == 0) {
  message("All packages installed. You are ready for class.")
} else {
  message("Still missing: ", paste(still_missing, collapse = ", "))
}
