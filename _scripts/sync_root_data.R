# sync_root_data.R
# Copies every unit's data file (content/*/data, homeworks/*/data,
# vignettes/*/data) into one root-level data/ folder.
#
# Why: rendering runs each .qmd from its own folder, so "data/x.csv" finds the
# unit's copy. Running chunks interactively runs from the project root, so the
# same "data/x.csv" finds the copy made here. No setwd() or here() needed.
#
# The unit folders stay the source of truth: edit data there, not in data/.
# Runs automatically as a pre-render step (_quarto.yml); run by hand with
#   Rscript _scripts/sync_root_data.R
# data/ is gitignored, since it is only a local convenience copy.

suppressPackageStartupMessages(library(dplyr))

unit_files <- list.files(
  c("content", "homeworks", "vignettes"),
  recursive = TRUE, full.names = TRUE
)

data_df <- tibble(path = unit_files) %>%
  filter(
    grepl("(^|/)data/[^/]+$", path),
    basename(path) != "README.md"
  ) %>%
  mutate(
    file = basename(path),
    mtime = file.mtime(path),
    size = file.size(path)
  )

# Same file name in several units: warn if their sizes differ, then use the
# most recently modified copy.
clash_df <- data_df %>%
  group_by(file) %>%
  filter(n_distinct(size) > 1) %>%
  ungroup()

if (nrow(clash_df) > 0) {
  message(
    "sync_root_data.R: these names differ between units (newest copy used): ",
    paste(unique(clash_df$file), collapse = ", ")
  )
}

latest_df <- data_df %>%
  group_by(file) %>%
  slice_max(mtime, n = 1, with_ties = FALSE) %>%
  ungroup()

dir.create("data", showWarnings = FALSE)
copied <- file.copy(
  latest_df$path, file.path("data", latest_df$file),
  overwrite = TRUE, copy.date = TRUE
)
message("sync_root_data.R: ", sum(copied), " data files copied to data/")

# Shared themes/functions script: ONE source of truth at
#   themes_functions/r_themes_and_functions.R   (project root, tracked in git)
# Copied into every unit whose .qmd mentions it, so source() and the
# "Tools script" download button work from the unit folder. The unit copies are
# gitignored: edit the root copy only.
theme_src <- "themes_functions/r_themes_and_functions.R"

if (file.exists(theme_src)) {
  qmd_files <- list.files(c("content", "homeworks", "vignettes"), "\\.qmd$",
                          recursive = TRUE, full.names = TRUE)
  qmd_files <- qmd_files[!grepl("(^|/)_keys/", qmd_files)]

  theme_units <- tibble(qmd = qmd_files) %>%
    filter(vapply(qmd, function(f) any(grepl("r_themes_and_functions", readLines(f, warn = FALSE))),
                  logical(1))) %>%
    distinct(unit = dirname(qmd)) %>%
    pull(unit)

  for (unit in theme_units) {
    dest <- file.path(unit, theme_src)
    dir.create(dirname(dest), showWarnings = FALSE, recursive = TRUE)
    if (!file.exists(dest) || tools::md5sum(dest) != tools::md5sum(theme_src)) {
      file.copy(theme_src, dest, overwrite = TRUE, copy.date = TRUE)
    }
  }
  message("sync_root_data.R: themes script synced into ", length(theme_units), " units")
}
