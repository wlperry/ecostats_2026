# Data: PCA 1 · Introduction to PCA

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

## `crab_burrows.csv`

Red land crab (*Gecarcoidea natalis*) burrows and biomass in rainforest quadrats on Christmas Island.

- **One row is:** one quadrat (18 rows)
- **Source:** Green, P. T. (1997). As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press.

| Column | What it is |
|---|---|
| `SITE` | Site: `DS` or `LS` |
| `QUADNUM` | Quadrat number |
| `TOTMASS` | Total crab biomass in the quadrat (kg) |
| `BURROWS` | Number of burrows |

## `darlingtonia.csv`

Morphology of cobra lily (*Darlingtonia californica*) pitchers from four sites in the Siskiyou Mountains, Oregon and California.

- **One row is:** one pitcher (plant) (87 rows)
- **Source:** Ellison, A. M. & Farnsworth, E. J., as distributed with Gotelli, N. J. & Ellison, A. M. *A Primer of Ecological Statistics*. Sinauer. (Ch. 12)

| Column | What it is |
|---|---|
| `site` | Site code: `TJH`, `DG`, `LEH` or `HD` |
| `height` | Pitcher height (mm) |
| `mouth_diam` | Diameter of the pitcher mouth (mm) |
| `tube_diam` | Diameter of the tube (mm) |
| `keel_diam` | Diameter of the keel (mm) |
| `wing1_length` | Length of the first fishtail wing (mm) |
| `wing2_length` | Length of the second wing (mm) |
| `wingsprea` | Spread between the wing tips (mm) |
| `hoodmass_g` | Dry mass of the hood (g) |
| `tubemass_g` | Dry mass of the tube (g) |
| `wingmass_g` | Dry mass of the wings (g) |
