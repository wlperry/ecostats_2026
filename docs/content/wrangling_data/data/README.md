# Data: Wrangling Your Data

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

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

## `pine_needles_error.csv`

A deliberately messy copy of the pine needle data, for practising data cleaning.

- **One row is:** one needle (with some duplicated rows) (69 rows)
- **Source:** Collected by the class, 2026. Each team's raw file was combined into this one; `source_file` records which file each row came from.

| Column | What it is |
|---|---|
| `Source File` | The team's original raw file name |
| `Team Name` | Team name, typed inconsistently |
| `Replicate #` | Needle number |
| `Side of Tree` | `sunny` or `shady`, with inconsistent capitals |
| `Needle Length (mm)` | Needle length (mm); some use a comma as the decimal mark, so R reads it as text |
| `Needle Width (mm)` | Needle width (mm) |

**Note:** Errors are on purpose: column names with spaces and symbols, inconsistent spelling and capitals, comma decimals and duplicate rows.
