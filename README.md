# ecostats_2026

Quarto website for UMD Ecological Statistics (EcoStats) 2026, served by GitHub
Pages from `docs/` at <https://wlperry.github.io/ecostats_2026>.

## Layout

```
_schedule.yml          the course order: weeks, modules and their links (edit this to reorder)
index.qmd              schedule page, built from _schedule.yml
syllabus.qmd, setup.qmd, overview.qmd, which_test.qmd, links.qmd, about.qmd
content/<topic>/       one folder per unit
  <topic>_lecture.qmd    web page + RevealJS slides + Word handout
  <topic>_activity.qmd   web page + Word worksheet
  data/ images/ scripts/
homeworks/<name>/      homework pages (+ data/)
vignettes/<topic>_vignette/   step-by-step test walk-throughs
vignettes/code_NN_<topic>/    common-code pages (NN sets their order)
themes_functions/      r_themes_and_functions.R: the ONE copy; edit it here
_scripts/              pre-render and maintenance scripts
_templates/            shared front matter (_lectures.yml, activities.yml)
_filters/ _includes/ css/ ms_templates/   site styling and Word reference docs
archive/               retired units (tracked, not rendered)
docs/                  rendered site (tracked; this is what GitHub Pages serves)
```

Local only, never committed: `_instructor_notes/`, `quizzes/`, `homeworks/_keys/`,
`shiny_apps/`, `readings/books_data/stats sites and archives/`.

## Render

```bash
quarto render            # whole site; pre-render scripts run first
quarto preview           # live preview while editing
```

Before each render, `_scripts/` does two things:

- `sync_order_from_schedule.R` stamps `order:` and `week:` from `_schedule.yml`
  into each page.
- `sync_root_data.R` copies every unit's `data/` files into a root `data/` folder,
  so chunks run interactively from the project root. It also copies
  `themes_functions/r_themes_and_functions.R` into each unit that uses it.

`freeze: auto` re-runs R code only for pages whose `.qmd` changed. Delete
`_freeze/` to force a full re-run (e.g. after changing a data file or packages).

## Add a unit

1. Make `content/<topic>/` with `data/`, `images/`, `scripts/`.
2. Copy the front matter from an existing lecture/activity. Lectures need only
   `title`, `subtitle`, `description`, `categories`, `author`, the
   `metadata-files: ../../_templates/_lectures.yml` line and the three-line
   `format:` list. Everything else comes from the template.
3. Add the module to `_schedule.yml`.
4. `Rscript _scripts/check_schedule_links.R` to confirm every path exists.
5. If you used chunk labels, `Rscript _scripts/name_chunks.R --check <file>`.

Name images by what they show (`t_distribution_curve.png`), not `clipboard-123.png`.

## Other scripts

- `vignettes/make_vignette_scripts.R`: rebuild each vignette's downloadable `.R`.
- `homeworks/make_answer_sheets.R`: build homework answer sheets.
- `setup_env.R`: student package installer (linked from `setup.qmd`).
