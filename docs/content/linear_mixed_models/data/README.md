# Data: Linear Mixed Models

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `andrew.csv`

Algal cover in a field experiment that set sea urchin density in patches of rocky reef.

- **One row is:** one quadrat (80 rows)
- **Source:** Andrew, N. L. & Underwood, A. J. (1993). Density-dependent foraging in the sea urchin *Centrostephanus rodgersii* on shallow subtidal reefs in New South Wales, Australia. *Marine Ecology Progress Series*, 99, 89–98. As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press.

| Column | What it is |
|---|---|
| `treat` | Urchin density: `control` (natural, 100%), `dens_66`, `dens_33` or `removal` (0%) |
| `patch` | Patch number (1–16, four per treatment) |
| `quad` | Quadrat within patch (1–5) |
| `algae` | Cover of filamentous algae (%) |

**Note:** The patch is the experimental unit. The five quadrats in a patch are not independent.

## `sargent_lodge_crayfish.csv`

Growth of young rusty crayfish (*Faxonius rusticus*) from native (Ohio) and invasive (Wisconsin) populations, raised in three lakes.

- **One row is:** one crayfish (84 rows)
- **Source:** Sargent, L. W. & Lodge, D. M. (2014). Evolution of invasive traits in nonindigenous species: increased survival and faster growth in invasive populations of rusty crayfish (*Orconectes rusticus*). *Evolutionary Applications*, 7, 949–961.

| Column | What it is |
|---|---|
| `range` | Source population: `Native` or `Invasive` |
| `lake` | Lake the crayfish was raised in: `Big`, `High` or `Papoose` |
| `collection_loc` | Where the mother was collected |
| `mat_id` | Mother (maternal family) ID; siblings share an ID |
| `initial_length` | Carapace length at the start (mm) |
| `final_length` | Carapace length at the end (mm) |
| `days` | Days of growth |
| `growth_per_day` | Growth rate: (final − initial length) / days (mm day⁻¹) |
| `avg_temp` | Mean water temperature during growth (°C) |

## `willow_streams_simulated.csv`

Simulated counts of aquatic insects in reference, willow and willow-removed reaches of three streams, for practising mixed models.

- **One row is:** one sample (135 rows)
- **Source:** Simulated for this course. Not real data.

| Column | What it is |
|---|---|
| `stream` | Stream: `A`, `B` or `C` |
| `reach` | Reach type: `reference`, `willow` or `removed` |
| `sample` | Sample number within a reach |
| `insects` | Number of insects counted |
