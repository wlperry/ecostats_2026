# Data: Homework 7 — Linear Mixed Models

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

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
