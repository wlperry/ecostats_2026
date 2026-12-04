# Data: Model Selection and AIC

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `gotelli_ant_species.csv`

Ant species richness at 22 sites in New England, with each site's latitude and elevation.

- **One row is:** one site (22 rows)
- **Source:** Gotelli, N. J. & Ellison, A. M. (2002). Biogeography at a regional scale: determinants of ant species density in New England bogs and forests. *Ecology*, 83, 1604–1609. As distributed with Gotelli, N. J. & Ellison, A. M. *A Primer of Ecological Statistics*. Sinauer.

| Column | What it is |
|---|---|
| `latitude` | Latitude (decimal degrees N) |
| `elevation_m` | Elevation (m) |
| `n_ant_species` | Number of ant species found |

## `loyn_birds.csv`

Forest bird abundance in 56 forest patches in south-eastern Victoria, Australia, with patch and landscape variables.

- **One row is:** one forest patch (56 rows)
- **Source:** Loyn, R. H. (1987). Effects of patch area and habitat on bird abundances, species numbers and tree health in fragmented Victorian forests. In *Nature Conservation: The Role of Remnants of Native Vegetation*. Surrey Beatty & Sons. As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press.

| Column | What it is |
|---|---|
| `abundance` | Mean number of forest birds per survey |
| `area_ha` | Patch area (ha) |
| `year_isolated` | Year the patch was isolated |
| `dist_m` | Distance to the nearest patch (m) |
| `dist_larger_m` | Distance to the nearest larger patch (m) |
| `grazing` | Livestock grazing intensity, 1 (light) to 5 (heavy) |
| `altitude_m` | Altitude (m) |
| `grazing_class` | Grazing intensity as words: `light` … `intense` |

**Note:** Area and the two distances are strongly right-skewed. The course log-transforms them before modelling.
