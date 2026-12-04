# Data: Homework 4 — Two-Way ANOVA

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `reich_leaf_area.csv`

Leaf area of shrubs and trees at four locations in the Americas.

- **One row is:** one species at one location (58 rows)
- **Source:** Reich, P. B. et al. (1998), as distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press.

| Column | What it is |
|---|---|
| `LOCATION` | Location: `Newmex` (New Mexico), `Scarolin` (South Carolina), `Venezuel` (Venezuela) or `Wiscons` (Wisconsin) |
| `FUNCTION` | Growth form: `Shrub` or `Tree` |
| `LEAFAREA` | Leaf area, in the book's units; `.` marks a missing value |

**Note:** Missing values are coded `.`, so read it with `read_csv(..., na = c(".", ""))`.
