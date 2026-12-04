# Data: Power and Type I & II Error

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `horned_lizards.csv`

Squamosal horn length of flat-tailed horned lizards that were alive, and of lizards killed by loggerhead shrikes.

- **One row is:** one lizard (185 rows)
- **Source:** Young, K. V., Brodie, E. D. Jr. & Brodie, E. D. III (2004). How the horned lizard got its horns. *Science*, 304, 65. As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `squamosal_horn_length_mm` | Squamosal horn length (mm); one is missing |
| `survival` | `living` or `killed` (by a shrike) |

## `lizards.csv`

Body length of lizards and whether each was sexually mature.

- **One row is:** one lizard (44 rows)
- **Source:** Course data set (source not recorded).

| Column | What it is |
|---|---|
| `length` | Body length (mm) |
| `mature` | Mature (1) or immature (0) |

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
