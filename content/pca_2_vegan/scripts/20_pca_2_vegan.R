# ==========================================================
# Activity 20 - PCA 2: Do four fens grow different cobra lilies?
# Name:
# Date:
#
# Save as scripts/20_pca_2_vegan.R
#
# The libraries, the data read, the scores table, the letters
# and the whole final figure are written for you: run them
# and read them.
#
# Every other section has an EXAMPLE in the comments. It is
# the real code with made-up names. Copy it under the
# example, delete the #, and swap the names using the
# "Swap:" line. That is all the typing there is.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(vegan)          # rda(), scores(), adonis2(), betadisper()
library(pairwiseAdonis) # pairwise.adonis()
library(factoextra)     # fviz_contrib(), fviz_pca_biplot()
library(psych)          # KMO(), fa.parallel()
library(GGally)         # ggpairs()
library(emmeans)        # emmeans(), mvcontrast()
library(multcompView)   # multcompLetters()
library(janitor)        # clean_names()
library(tidyverse)

options(scipen = 999)

# parallel analysis and PERMANOVA shuffle at random; this fixes your numbers
set.seed(42)

invisible(NULL)


# ---- 1 The data ------------------------------------------
darlingtonia <- read_csv("data/darlingtonia.csv") %>%
  clean_names() %>%
  mutate(site = factor(site))

# PCA can only use the numbers: drop site
darl_numeric <- darlingtonia %>%
  select(where(is.numeric))

count(darlingtonia, site)

invisible(NULL)


# ---- 2 Is a PCA worth doing? -----------------------------
# EXAMPLE
#   ggpairs(my_numbers)                     # every pair + r
#   KMO(cor(my_numbers))$MSA                # > 0.6 is OK
#
# Swap: my_numbers -> darl_numeric




invisible(NULL)


# ---- 3 Run the PCA ---------------------------------------
# EXAMPLE
#   my_pca <- prcomp(my_numbers, center = TRUE, scale. = TRUE)
#   summary(my_pca)                         # % variance
#
#   my_cov <- prcomp(my_numbers, center = TRUE)   # no scale.
#   summary(my_cov)
#   my_cov$rotation[, 1]                    # who runs PC1?
#
# Swap: my_numbers -> darl_numeric, my_pca -> darl_pca,
#       my_cov -> darl_cov




invisible(NULL)


# ---- 4 How many components? ------------------------------
# EXAMPLE
#   my_rda <- rda(my_numbers, scale = TRUE)   # vegan PCA
#   summary(eigenvals(my_rda))      # Kaiser (> 1) and 80%
#   screeplot(my_rda, bstick = TRUE)          # elbow + stick
#   fa.parallel(my_numbers, fa = "pc", n.iter = 100)
#
# Swap: my_numbers -> darl_numeric, my_rda -> darl_rda




invisible(NULL)


# ---- 5 Reading the axes ----------------------------------
# EXAMPLE
#   round(my_pca$rotation[, 1:3], 2)                 # loadings
#   fviz_contrib(my_pca, choice = "var", axes = 1)   # PC1
#   fviz_contrib(my_pca, choice = "var", axes = 2)   # PC2
#
# Swap: my_pca -> darl_pca
#
# Then read the 🔑 box on the activity page: PC1 is SIZE.
# For body measurements: log first, and ask whether size
# is hiding the answer. (You will need this later.)




invisible(NULL)


# ---- 6 Sites on the map ----------------------------------
# EXAMPLE
#   fviz_pca_biplot(my_pca, geom.ind = "point",
#                   habillage = my_data$group,
#                   addEllipses = TRUE, col.var = "black",
#                   repel = TRUE)
#
# Swap: my_pca -> darl_pca, my_data$group -> darlingtonia$site




invisible(NULL)


# ---- 7 MANOVA on PC1 and PC2 -----------------------------
# Written for you: plant scores on PC1 and PC2, plus site
# >> TURN ON: these lines use darl_rda from Section 4.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# darl_scores <- scores(darl_rda, display = "sites",
#                       choices = 1:2, scaling = 1) %>%
#   as_tibble() %>%
#   mutate(site = darlingtonia$site)

# darl_scores

# EXAMPLE
#   my_manova <- manova(cbind(PC1, PC2) ~ group, data = my_scores)
#   summary(my_manova, test = "Pillai")      # one test, both axes
#
# Swap: my_manova -> pc_manova, group -> site,
#       my_scores -> darl_scores




invisible(NULL)


# ---- 8 Which sites differ? -------------------------------
# EXAMPLE
#   my_lm  <- lm(cbind(PC1, PC2) ~ group, data = my_scores)
#   my_emm <- emmeans(my_lm, ~ group | rep.meas)
#
#   my_pairs <- mvcontrast(my_emm, "pairwise",     # 2-D F per pair
#                          mult.name = "rep.meas", adjust = "holm")
#   my_pairs
#
# Swap: my_ -> pc_ (pc_lm, pc_emm, pc_pairs), group -> site,
#       my_scores -> darl_scores




# Written for you: turn the six p-values into letters
# >> TURN ON: these lines use pc_pairs from the EXAMPLE above.
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# pc_letters <- pc_pairs %>%
#   as_tibble() %>%
#   mutate(contrast = str_remove_all(contrast, " ")) %>%
#   select(contrast, p.value) %>%
#   deframe() %>%
#   multcompLetters()

# pc_letters$Letters

invisible(NULL)


# ---- 9 PC1 and PC3 - you write this one -----------------
# No example. Copy Sections 7 and 8 down here and change:
#   choices = 1:2      -> choices = c(1, 3)
#   darl_scores        -> darl_scores3
#   cbind(PC1, PC2)    -> cbind(PC1, PC3)
#   pc_ names          -> pc3_ names (pc3_manova, pc3_pairs ...)




invisible(NULL)


# ---- 10 RDA and PERMANOVA --------------------------------
# EXAMPLE
#   my_rda2 <- rda(my_numbers ~ group, data = my_data, scale = TRUE)
#   anova(my_rda2, permutations = 999)        # pseudo-F, p
#
#   my_dist <- vegdist(scale(my_numbers), method = "euclidean")
#   adonis2(my_dist ~ group, data = my_data, permutations = 999)
#   permutest(betadisper(my_dist, my_data$group))   # spread
#
#   pairwise.adonis(scale(my_numbers), my_data$group,
#                   sim.method = "euclidean", p.adjust.m = "holm")
#
# Swap: my_numbers -> darl_numeric, my_rda2 -> site_rda,
#       my_dist -> darl_dist, ~ group -> ~ site,
#       data = my_data -> data = darlingtonia,
#       my_data$group -> darlingtonia$site




invisible(NULL)


# ---- 11 The final figure ---------------------------------
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
# Written for you: run it, read it, save it.
# site means and SEs on both axes, plus a label position
# pushed out from (0, 0) so it never sits on the cross
# >> TURN ON: these lines use darl_scores (Section 7) and pc_letters (Section 8).
#    Once that works, delete the # at the start of each
#    line below (select them, then Ctrl/Cmd + Shift + C
#    in RStudio, or Ctrl/Cmd + / in Positron).
# site_means <- darl_scores %>%
#   group_by(site) %>%
#   summarize(pc1 = mean(PC1), pc1_se = sd(PC1) / sqrt(n()),
#             pc2 = mean(PC2), pc2_se = sd(PC2) / sqrt(n())) %>%
#   mutate(letter  = pc_letters$Letters[as.character(site)],
#          angle   = atan2(pc2, pc1),
#          label_x = pc1 + 0.35 * cos(angle),
#          label_y = pc2 + 0.35 * sin(angle))

# ggplot(site_means, aes(pc1, pc2, colour = site)) +
#   geom_hline(yintercept = 0, colour = "grey85") +
#   geom_vline(xintercept = 0, colour = "grey85") +
#   geom_point(data = darl_scores, aes(PC1, PC2), alpha = 0.35) +
#   geom_segment(aes(xend = label_x, yend = label_y)) +
#   geom_errorbar(aes(ymin = pc2 - pc2_se, ymax = pc2 + pc2_se),
#                 width = 0, linewidth = 1) +
#   geom_errorbar(aes(xmin = pc1 - pc1_se, xmax = pc1 + pc1_se),
#                 width = 0, linewidth = 1, orientation = "y") +
#   geom_point(aes(fill = site), shape = 21, size = 4, colour = "black") +
#   geom_label(aes(label_x, label_y,
#                  label = paste0(site, " (", letter, ")")),
#              fill = "white") +
#   labs(x = "PC1 (49.9%): high = small plants",
#        y = "PC2 (17.7%): high = slender tubes",
#        caption = "Mean ± 1 SE. Sites sharing a letter do not differ (MANOVA pairwise F, Holm).") +
#   coord_equal() +
#   theme_classic() +
#   theme(legend.position = "none")

# ggsave("figures/20_pca_site_means.pdf", width = 7, height = 5)

invisible(NULL)
