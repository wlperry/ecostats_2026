# Project instructions for Claude

## Environment
- This is a Docker sandbox with R, Quarto, pandoc, and poppler-utils installed.
- Core packages: tidyverse, here, janitor, afex, lme4, lmerTest, glmmTMB, DHARMa,
  emmeans, multcomp, car, performance, vegan, FactoMineR, factoextra, broom,
  broom.mixed, ggeffects, patchwork, rmarkdown, knitr, quarto.
- Run R with `Rscript file.R` or `Rscript -e '...'`. Render with `quarto render`.
- If a package is missing, install it with `install.packages()` and tell me which
  one so I can add it to setup_env.R.

## Reference library (if mounted)
- Read-only reference material is in `/references` (textbooks, papers, course notes).
- Check `/references` before guessing at methods, notation, or course conventions.
- For long PDFs, extract text first instead of reading the whole PDF:
  `pdftotext -layout /references/book.pdf /tmp/book.txt`, then search it with `grep -n`.
- Cite the file and page/section you relied on.

## Coding conventions (edit to taste)
- Tidyverse style, `%>%` pipe, explicit pipelines rather than loops.
- Object suffixes: `_df` data frames, `_plot` plots, `_model` models.
- Name every Quarto/R Markdown chunk.
- Check model assumptions (DHARMa residuals) before reporting results.

## This project
- What it is: Quarto website for the UMD Biostatistics / EcoStats 2026 course, published
  to GitHub Pages at https://wlperry.github.io/ecostats_2026. Course schedule lives in
  `_schedule.yml` (synced into the site by `_scripts/sync_order_from_schedule.R` as a pre-render step).
  Maintenance and pre-render scripts live in `_scripts/`; see README.md for the layout.
- Layout: unit pages in `content/<topic>/`, homeworks in `homeworks/`, site pages at the
  root (`index`, `syllabus`, `overview`, `lectures`, `activities`, `links`, `about`).
  Retired units go in `archive/` (kept in git, not rendered). Vignettes are
  `vignettes/<topic>_vignette/` (no week numbers; old numbered URLs redirect via `aliases:`).
- Shared R helpers: `themes_functions/r_themes_and_functions.R` at the root is the only
  copy to edit; `_scripts/sync_root_data.R` copies it into each unit (unit copies are gitignored).
- Lecture/activity settings live in `_templates/_lectures.yml` and `_templates/activities.yml`.
- Name images descriptively (no `clipboard-*.png`).
- Data lives in: each unit's own `content/<topic>/data/` (cleaned, renamed copies).
  `readings/books_data/` holds the course's own files; the textbook companion archives
  under `stats sites and archives/` are untracked and duplicated in `/references/stats_book_data_archive`.
- Outputs go to: `docs/` (rendered site, tracked, served by GitHub Pages). `_freeze/` and
  `*_cache/` are not tracked.
- Instructor-only, never committed (gitignored, local): `quizzes/`, `homeworks/_keys/`,
  `shiny_apps/`, `_instructor_notes/`. Never move these into tracked or rendered locations.
- Don't commit PDFs; I (the user) push to GitHub myself.
