# Data: GLM & Logistic Regression

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `bolger.csv`

Presence of native rodents in isolated canyon fragments of coastal sage scrub in San Diego, California.

- **One row is:** one canyon fragment (25 rows)
- **Source:** Bolger, D. T. et al. (1997). Response of rodents to habitat fragmentation in coastal southern California. *Ecological Applications*, 7, 552–563. As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press. (Box 13-2)

| Column | What it is |
|---|---|
| `PERSHRUB` | Shrub cover (%) |
| `DISTX` | Distance to the nearest large source canyon (m) |
| `AGE` | Years since the fragment was isolated |
| `RODENTSP` | Native rodents present (1) or absent (0) |

## `galapagos_species_area.csv`

Island area and number of plant species on 17 Galápagos islands: a classic species–area data set.

- **One row is:** one island (17 rows)
- **Source:** As distributed with Gotelli, N. J. & Ellison, A. M. *A Primer of Ecological Statistics*. Sinauer.

| Column | What it is |
|---|---|
| `island` | Island name |
| `area_km2` | Island area (km²) |
| `n_species` | Number of plant species |

## `gotelli_ant_species.csv`

Ant species richness at 22 sites in New England, with each site's latitude and elevation.

- **One row is:** one site (22 rows)
- **Source:** Gotelli, N. J. & Ellison, A. M. (2002). Biogeography at a regional scale: determinants of ant species density in New England bogs and forests. *Ecology*, 83, 1604–1609. As distributed with Gotelli, N. J. & Ellison, A. M. *A Primer of Ecological Statistics*. Sinauer.

| Column | What it is |
|---|---|
| `latitude` | Latitude (decimal degrees N) |
| `elevation_m` | Elevation (m) |
| `n_ant_species` | Number of ant species found |

## `guppy_cold_death.csv`

Survival of guppies held at a cold temperature for different lengths of time.

- **One row is:** one fish (160 rows)
- **Source:** As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `fish` | Fish ID |
| `exposure_min` | Time in the cold (min): 3, 8, 12 or 18 |
| `mortality` | Died (1) or survived (0) |

## `polis.csv`

Presence of the lizard *Uta* on islands in the Gulf of California, and each island's perimeter to area ratio.

- **One row is:** one island (20 rows)
- **Source:** Polis, G. A. et al. (1998). As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press. (Box 13-1)

| Column | What it is |
|---|---|
| `ISLAND` | Island name |
| `PARATIO` | Perimeter to area ratio |
| `UTA` | *Uta* present (`P`) or absent (`A`) |
| `PA` | *Uta* present (1) or absent (0) |
| `PREDICT` | Fitted probability from the book's model; not used |

**Note:** Missing values are coded `.`, so read it with `read_csv(..., na = c(".", ""))`.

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
