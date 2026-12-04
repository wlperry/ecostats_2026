# Data: ANCOVA

These are the data files for this unit. Each section says what a file holds, what one row is, where it came from, and what each column means.

## `gray_I3_I8.csv`

Length and mass of Arctic grayling (*Thymallus arcticus*) caught in two Alaskan tundra lakes, I3 and I8.

- **One row is:** one fish (168 rows)
- **Source:** Arctic Long-Term Ecological Research (LTER) program, Toolik Field Station, Alaska.

| Column | What it is |
|---|---|
| `site` | Site number |
| `lake` | Lake: `I3` or `I8` |
| `species` | Species (all `arctic grayling`) |
| `length_mm` | Length (mm) |
| `mass_g` | Mass (g); a few are missing |

## `partridge.csv`

Longevity of male fruit flies (*Drosophila melanogaster*) kept with different numbers and types of females, with thorax length as a measure of body size.

- **One row is:** one male fly (125 rows)
- **Source:** Partridge, L. & Farquhar, M. (1981). Sexual activity reduces lifespan of male fruitflies. *Nature*, 294, 580–582. As distributed with Quinn, G. P. & Keough, M. J. (2002). *Experimental Design and Data Analysis for Biologists*. Cambridge University Press. (Box 12-1)

| Column | What it is |
|---|---|
| `PARTNERS` | Number of females kept with the male: 0, 1 or 8 |
| `TYPE` | Type of female: 0 = inseminated, 1 = virgin, 9 = no females |
| `TREATMEN` | Treatment code 1–5: 1 eight inseminated, 2 no females, 3 one inseminated, 4 one virgin, 5 eight virgin |
| `LONGEV` | Longevity (days) |
| `LLONGEV` | log₁₀ of longevity |
| `THORAX` | Thorax length (mm) |
| `RESID1, PREDICT1, RESID2, PREDICT2` | Residuals and fitted values from the book's models; not used in the course |

**Note:** The treatment codes are not in an obvious order. Recode them before you use them.
