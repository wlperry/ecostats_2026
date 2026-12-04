# Data: Correlation vs Linear Models

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `booby_aggression.csv`

Number of visits Nazca booby nestlings received from unrelated adults, and how aggressive the same birds were as adults.

- **One row is:** one bird (24 rows)
- **Source:** As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `visits_as_nestling` | Visits from non-parent adults while a nestling |
| `future_aggression` | Aggressive behaviour as an adult (a standardised score) |

## `galapagos_species_area.csv`

Island area and number of plant species on 17 Galápagos islands: a classic species–area data set.

- **One row is:** one island (17 rows)
- **Source:** As distributed with Gotelli, N. J. & Ellison, A. M. *A Primer of Ecological Statistics*. Sinauer.

| Column | What it is |
|---|---|
| `island` | Island name |
| `area_km2` | Island area (km²) |
| `n_species` | Number of plant species |

## `lion_noses.csv`

Age of male lions and the proportion of black pigmentation on their noses.

- **One row is:** one lion (32 rows)
- **Source:** Whitman, K., Starfield, A. M., Quadling, H. S. & Packer, C. (2004). Sustainable trophy hunting of African lions. *Nature*, 428, 175–178. As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `proportion_black` | Proportion of the nose that is black (0–1) |
| `age_years` | Age (years) |

## `prairie_stability.csv`

Plant species richness and the year-to-year stability of plant biomass in grassland plots.

- **One row is:** one plot (161 rows)
- **Source:** Tilman, D., Reich, P. B. & Knops, J. M. H. (2006). Biodiversity and ecosystem stability in a decade-long grassland experiment. *Nature*, 441, 629–632. As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `species_number` | Number of plant species sown in the plot |
| `biomass_stability` | Stability of biomass over time (mean / SD) |

## `rope_trick.csv`

Accounts of the Indian rope trick: how long ago the teller saw it and how impressive their account is.

- **One row is:** one account (21 rows)
- **Source:** Wiseman, R. & Lamont, P. (1996). Unravelling the Indian rope-trick. *Nature*, 383, 212–213. As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `years_since_seen` | Years between seeing the trick and telling it |
| `impressiveness` | Impressiveness of the account, scored 1 (least) to 5 (most) |
