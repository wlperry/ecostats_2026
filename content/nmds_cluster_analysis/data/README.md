# Data: NMDS & Cluster Analysis

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `DoubsEnv.csv`

Environmental variables at 30 sites along the Doubs River, France and Switzerland (site 8 is dropped in some analyses because no fish were caught there).

- **One row is:** one river site (29 rows)
- **Source:** Verneaux, J. (1973), as distributed with Borcard, D., Gillet, F. & Legendre, P. (2018). *Numerical Ecology with R*, 2nd ed. Springer.

| Column | What it is |
|---|---|
| `(first, unnamed)` | Site number |
| `das` | Distance from the source (km) |
| `alt` | Altitude (m) |
| `pen` | Slope (‰) |
| `deb` | Mean minimum discharge (m³ s⁻¹) |
| `pH` | pH |
| `dur` | Calcium hardness (mg L⁻¹) |
| `pho` | Phosphate (mg L⁻¹) |
| `nit` | Nitrate (mg L⁻¹) |
| `amm` | Ammonium (mg L⁻¹) |
| `oxy` | Dissolved oxygen (mg L⁻¹) |
| `dbo` | Biological oxygen demand (mg L⁻¹) |

## `DoubsSpe.csv`

Abundance of 27 fish species at the same Doubs River sites as `DoubsEnv.csv`.

- **One row is:** one river site (same order as `DoubsEnv.csv`) (29 rows)
- **Source:** Verneaux, J. (1973), as distributed with Borcard, D., Gillet, F. & Legendre, P. (2018). *Numerical Ecology with R*, 2nd ed. Springer.

| Column | What it is |
|---|---|
| `(first, unnamed)` | Site number |
| `CHA … ANG` | One column per fish species, named with a three-letter code (e.g. `TRU` brown trout, `CHA` bullhead). Values are abundance classes from 0 (absent) to 5 (most abundant). |
