# ==========================================================
# Accessory script 20b - PCA 2: do the sites differ in 2-D?
#   RDA in vegan  ->  PERMANOVA  ->  MANOVA on PC1 + PC2
#   -> multivariate pairwise F tests  ->  mean +/- SE plot
#
# This script is COMPLETE. Run it top to bottom from the
# unit folder (the one that holds data/).
#
# Why this script exists
#   In class we ran one ANOVA per PC (PC1, then PC2, ...).
#   But a site sits at ONE point in PC1-PC2 space, not on
#   two separate number lines. Here every test asks the
#   2-D question once: do the site centroids differ when
#   PC1 and PC2 are considered TOGETHER? No per-axis ANOVAs.
# ==========================================================

# ---- Libraries -------------------------------------------
library(vegan)          # rda(), adonis2(), betadisper()
# pairwiseAdonis is not on CRAN. Install it once with:
# remotes::install_github("pmartinezarbizu/pairwiseAdonis/pairwiseAdonis")
library(pairwiseAdonis) # pairwise.adonis()
library(emmeans)        # emmeans(), mvcontrast()
library(multcompView)   # multcompLetters()
library(janitor)        # clean_names()
library(ggrepel)        # geom_text_repel()
library(tidyverse)

options(scipen = 999)

# PERMANOVA uses permutations; this fixes your p-values
set.seed(42)


# ---- 1 The data ------------------------------------------
darlingtonia <- read_csv("data/darlingtonia.csv") %>%
  clean_names() %>%
  mutate(site = factor(site))

darl_numeric <- darlingtonia %>% select(where(is.numeric))

# plants per site
darlingtonia %>% count(site)


# ---- 2 The PCA in vegan ----------------------------------
# rda() with nothing after ~ IS a PCA.
# scale = TRUE -> correlation matrix (traits in different units)
darl_rda <- rda(darl_numeric, scale = TRUE)

# proportion of variance on each axis
summary(eigenvals(darl_rda))[, 1:3]

# site (plant) scores on PC1 and PC2.
# scaling = 1 keeps the DISTANCES between plants honest,
# which is what we want when we compare groups of plants.
pc_scores <- scores(darl_rda, display = "sites",
                    choices = 1:2, scaling = 1) %>%
  as_tibble() %>%
  bind_cols(site = darlingtonia$site)

# trait arrows, for the biplot at the end
trait_scores <- scores(darl_rda, display = "species",
                       choices = 1:2, scaling = 1) %>%
  as_tibble(rownames = "trait")

# Which way is "big"? Check the sign before you interpret.
# Negative loadings on PC1 for height and mass = big plants on the LEFT.
trait_scores %>% arrange(PC1)


# ---- 3 RDA: let site constrain the axes ------------------
# Now site goes after ~ : the traits are regressed on site,
# and the fitted values are ordinated.
site_rda <- rda(darl_numeric ~ site, data = darlingtonia, scale = TRUE)

# proportion of total variation explained by site
site_rda$CCA$tot.chi / site_rda$tot.chi
RsquareAdj(site_rda)$adj.r.squared

# permutation test of the whole model
anova(site_rda, permutations = 999)


# ---- 4 PERMANOVA on all ten traits -----------------------
# Euclidean distance on standardized traits = distance in the
# FULL PCA space (all 10 axes). So this asks: do the site
# centroids differ in multivariate trait space?
darl_dist <- vegdist(scale(darl_numeric), method = "euclidean")

darl_perm <- adonis2(darl_dist ~ site, data = darlingtonia,
                     permutations = 999)
darl_perm

# Same pseudo-F as the RDA test in Part 3. With Euclidean
# distance on scaled data, PERMANOVA and RDA are the same test.

# Assumption: PERMANOVA tests centroids, but it is also
# sensitive to differences in SPREAD. Check dispersion.
darl_disp <- betadisper(darl_dist, darlingtonia$site)
permutest(darl_disp, permutations = 999)

# mean distance of each plant to its site centroid (the spread)
darlingtonia %>%
  mutate(dist_to_centroid = darl_disp$distances) %>%
  group_by(site) %>%
  summarize(n = n(),
            mean_dist = mean(dist_to_centroid))

# Here p is right at 0.05: LEH plants are more spread out than
# HD plants, and HD has only 12 plants. So part of the PERMANOVA
# signal COULD be spread, not location. Say so in the write-up,
# and lean on the 2-D plot to show the centroids really move.

# Which pairs of sites differ? Pairwise PERMANOVA, one pair at a
# time, with the six p-values Holm-adjusted.
pair_perm <- pairwise.adonis(scale(darl_numeric), darlingtonia$site,
                             sim.method = "euclidean",
                             p.adjust.m = "holm",
                             perm = 999)
pair_perm
# Read the p.adjusted column. Ignore the sig column: its stars
# use a non-standard cut-off (0.012 gets only a ".").

# Compact letters from the pairwise PERMANOVA.
# multcompLetters() wants a named vector of p-values with
# names like "TJH-DG", so swap " vs " for "-" first.
perm_letters <- pair_perm %>%
  mutate(pairs = str_replace(pairs, " vs ", "-")) %>%
  select(pairs, p.adjusted) %>%
  deframe() %>%
  multcompLetters()

perm_letters$Letters
# Every site gets its own letter: all six pairs differ when
# all ten traits are used.


# ---- 5 MANOVA on PC1 and PC2 together --------------------
# The 2-D question on exactly the two axes we plot.
# One model, two responses bound with cbind().
pc_manova <- manova(cbind(PC1, PC2) ~ site, data = pc_scores)

# Pillai's trace is the most robust of the four statistics
summary(pc_manova, test = "Pillai")

# DO NOT follow this with summary.aov(pc_manova).
# That is two separate ANOVAs again - the thing we are avoiding.


# ---- 6 Post hoc: multivariate pairwise F tests -----------
# For each pair of sites, test whether the two centroids
# differ on PC1 and PC2 AT ONCE (a Hotelling T^2, turned into
# an F), using the pooled error from the full MANOVA.
# mvcontrast() does exactly this; Holm adjusts for 6 pairs.
pc_mlm <- lm(cbind(PC1, PC2) ~ site, data = pc_scores)

pc_emm <- emmeans(pc_mlm, ~ site | rep.meas)

pc_pairs <- mvcontrast(pc_emm, "pairwise",
                       mult.name = "rep.meas",
                       adjust = "holm")
pc_pairs

# Turn the adjusted p-values into compact letters.
# Sites that share a letter do NOT differ in 2-D.
pc_pairs_df <- as_tibble(pc_pairs) %>%
  mutate(contrast = str_replace_all(as.character(contrast), " ", ""))

site_letters <- multcompLetters(
  setNames(pc_pairs_df$p.value, pc_pairs_df$contrast))$Letters

site_letters


# ---- 7 Site means and SEs in 2-D -------------------------
site_means <- pc_scores %>%
  group_by(site) %>%
  summarize(n      = n(),
            pc1    = mean(PC1),
            pc1_se = sd(PC1) / sqrt(n),
            pc2    = mean(PC2),
            pc2_se = sd(PC2) / sqrt(n)) %>%
  mutate(letter = site_letters[as.character(site)])

site_means


# ---- 8 Plot A: the biplot, for orientation ----------------
# axis labels with % variance
pc_var <- round(100 * summary(eigenvals(darl_rda))[2, 1:2], 1)
pc_labs <- labs(x = paste0("PC1 (", pc_var[1], "%)"),
                y = paste0("PC2 (", pc_var[2], "%)"))

# shrink the trait arrows to fit inside the cloud of plants
arrow_mult <- 0.8 * max(abs(pc_scores[, 1:2])) /
  max(abs(trait_scores[, 2:3]))

ggplot() +
  geom_hline(yintercept = 0, colour = "grey85") +
  geom_vline(xintercept = 0, colour = "grey85") +
  geom_segment(data = trait_scores,
               aes(x = 0, y = 0,
                   xend = PC1 * arrow_mult, yend = PC2 * arrow_mult),
               arrow = arrow(length = unit(0.15, "cm")),
               colour = "grey60") +
  geom_text_repel(data = trait_scores,
                  aes(x = PC1 * arrow_mult, y = PC2 * arrow_mult,
                      label = trait),
                  colour = "grey45", size = 3) +
  geom_point(data = pc_scores,
             aes(PC1, PC2, colour = site), alpha = 0.35) +
  geom_point(data = site_means,
             aes(pc1, pc2, fill = site),
             shape = 21, size = 4, colour = "black") +
  pc_labs +
  labs(colour = "Site", fill = "Site") +
  coord_equal() +
  theme_minimal(base_size = 11)

# Reading the arrows: almost every size trait points LEFT, so
# LOW PC1 = BIG plants. Tube and keel diameter point DOWN, so
# LOW PC2 = fat tubes; HIGH PC2 = long wings, wide fishtail.


# ---- 9 Plot B: site means +/- SE in 2-D ------------------
# Every plant is a faint dot. Each site's mean sits on top as
# a cross: the big dot is the mean on PC1 and PC2, the arms are
# +/- 1 SE on each axis. Letters come from the 2-D pairwise
# F tests in Part 6, NOT from two separate ANOVAs.

# Push each label OUT from the middle of the plot, along the
# line from (0, 0) through the site mean, so it never sits on
# the cross. label_dist is how far out, in PC units.
label_dist <- 0.35
site_means <- site_means %>%
  mutate(angle   = atan2(pc2, pc1),
         label_x = pc1 + label_dist * cos(angle),
         label_y = pc2 + label_dist * sin(angle))

ggplot(site_means, aes(pc1, pc2, colour = site)) +
  geom_hline(yintercept = 0, colour = "grey85") +
  geom_vline(xintercept = 0, colour = "grey85") +
  # every plant, faint
  geom_point(data = pc_scores, aes(PC1, PC2, colour = site),
             alpha = 0.35, size = 1.5) +
  # a line from each mean out to its label
  geom_segment(aes(xend = label_x, yend = label_y),
               linewidth = 0.4) +
  # +/- 1 SE on PC2 (vertical arm)
  geom_errorbar(aes(ymin = pc2 - pc2_se, ymax = pc2 + pc2_se),
                width = 0, linewidth = 1) +
  # +/- 1 SE on PC1 (horizontal arm)
  geom_errorbar(aes(xmin = pc1 - pc1_se, xmax = pc1 + pc1_se),
                width = 0, linewidth = 1, orientation = "y") +
  # the site mean, outlined so it stands out from the plants
  geom_point(aes(fill = site), shape = 21, size = 4,
             colour = "black") +
  geom_label(aes(label_x, label_y,
                 label = paste0(site, " (", letter, ")")),
             size = 3.5, fill = "white") +
  pc_labs +
  labs(caption = paste("Faint dots = plants. Mean \u00b1 1 SE. Sites sharing a",
                       "letter do not differ\n(MANOVA pairwise F on PC1 + PC2, Holm).")) +
  coord_equal() +
  theme_minimal(base_size = 11) +
  theme(legend.position = "none")


# ---- 10 Writing it up -------------------------------------
# One sentence each, in biology:
#  - RDA / PERMANOVA: site explained __% of the variation in the
#    ten traits (pseudo-F = __, p = __); dispersions differed
#    only marginally (p = __).
#  - MANOVA on PC1 and PC2: Pillai = __, F = __, p = __.
#  - Pairwise 2-D F tests: which sites share a letter, and
#    which direction on the plot (bigger? wider fishtail?) the
#    odd site sits.
