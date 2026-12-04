# Data: Non-Parametric T-Tests

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `lake_trout.csv`

Length and mass of lake trout (*Salvelinus namaycush*) from six Alaskan tundra lakes.

- **One row is:** one fish (1502 rows)
- **Source:** Arctic Long-Term Ecological Research (LTER) program, Toolik Field Station, Alaska.

| Column | What it is |
|---|---|
| `sampling_site` | Lake sampled |
| `species` | Species (all `lake trout`) |
| `length_mm` | Length (mm); some missing |
| `mass_g` | Mass (g); some missing |
| `lake` | Lake (same as `sampling_site`) |

**Note:** Mass is strongly right-skewed, which is why the course uses it for log transformations and rank-based tests.

## `mice_weights.csv`

Body mass of mice from Sidney Island (San Juan Islands) and the nearby Vancouver mainland, used to test the island rule.

- **One row is:** one mouse (62 rows)
- **Source:** Course data set.

| Column | What it is |
|---|---|
| `sampling_site` | `Sidney Island` or `Vancouver` |
| `location` | `island` or `mainland` |
| `date_year` | Year caught |
| `mass_g` | Body mass (g); one is missing |

## `pine_data.csv`

Pine needle length and width measured by student teams in this course (2026), on the sunny and shady sides of pine trees.

- **One row is:** one needle (64 rows)
- **Source:** Collected by the class, 2026. Each team's raw file was combined into this one; `source_file` records which file each row came from.

| Column | What it is |
|---|---|
| `source_file` | The team's original raw file name |
| `team` | Team name |
| `replicate` | Needle number within a side of a tree (1–8) |
| `side` | Side of the tree: `sunny` or `shady` |
| `needle_length_mm` | Needle length (mm) |
| `needle_width_mm` | Needle width (mm) |

**Note:** Needles on the same tree are not independent. The tree (team), not the needle, is the replicate.

## `pine_data.xlsx`

The same pine needle data as `pine_data.csv`, saved as an Excel workbook, for practising `read_excel()`.

- **One row is:** one needle
- **Source:** Collected by the class, 2026. Each team's raw file was combined into this one; `source_file` records which file each row came from.
- **Used on:** not currently read by a page or script in this unit

## `sage_brush_crickets_feeding_mating.csv`

Time until female sagebrush crickets mated, for starved and fed females.

- **One row is:** one female cricket (24 rows)
- **Source:** As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `feeding_status` | `starved` or `fed` |
| `time_to_mating_h` | Time to mating (h) |
