# Data: Study Design & Sampling

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `knees.csv`

Shift in the circadian clock of volunteers given no light, light behind the knee, or light in the eyes.

- **One row is:** one volunteer (22 rows)
- **Source:** Wright, K. P. Jr. & Czeisler, C. A. (2002). Absence of circadian phase resetting in response to bright light behind the knees. *Science*, 297, 571. As used in Whitlock, M. C. & Schluter, D. *The Analysis of Biological Data*.

| Column | What it is |
|---|---|
| `subject` | Volunteer ID |
| `treatment` | `control` (no light), `knee` (light behind the knee) or `eyes` (light in the eyes) |
| `shift_h` | Shift in circadian phase (h); negative is a delay |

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

## `sponge_root_growth.csv`

Growth of red mangrove roots with two species of sponge, a foam control, or no attachment.

- **One row is:** one root (56 rows)
- **Source:** Ellison, A. M., Farnsworth, E. J. & Twilley, R. R. (1996). Facultative mutualism between red mangroves and root-fouling sponges in Belizean mangal. *Ecology*, 77, 2431–2444.

| Column | What it is |
|---|---|
| `root` | Root ID |
| `treatment` | `Control`, `Foam`, `Haliclona` or `Tedania` |
| `growth_mm_d` | Root growth (mm day⁻¹) |
