# ==========================================================
# Activity 21 - NMDS & Cluster Analysis
# Name:
# Date:
#
# Save as scripts/21_nmds_cluster_analysis.R
#
# The libraries and the data read are written for you.
# Every other section shows an EXAMPLE in the comments,
# using made-up names like my_comm. Read it, then type the
# real code UNDER it, using the Doubs fish. The code is
# on the activity page.
#
# Hand in this script at the end of class (marked + / -:
# it must run top to bottom with no errors).
# ==========================================================

# ---- Libraries -------------------------------------------
library(vegan)      # vegdist(), metaMDS(), adonis2(), betadisper(), envfit()
library(ggrepel)    # labels that don't overlap
library(tidyverse)

invisible(NULL)


# ---- 1 The data ------------------------------------------
doubs_spe <- read_csv("data/DoubsSpe.csv", show_col_types = FALSE) %>%
  rename(site = 1)

doubs_env <- read_csv("data/DoubsEnv.csv", show_col_types = FALSE) %>%
  rename(site = 1) %>%
  mutate(reach = cut(das, breaks = c(-Inf, 100, 250, Inf),
                     labels = c("Upstream", "Midstream", "Downstream")))

# the community table: numbers only, one row per site
fish <- doubs_spe %>%
  select(-site)

dim(fish)

invisible(NULL)


# ---- 2 Two distances -------------------------------------
# EXAMPLE
#   mean(my_comm == 0)                          # share of zeros
#
#   my_bray <- vegdist(my_comm, method = "bray")  # Bray-Curtis
#   my_euc  <- dist(my_comm)                      # Euclidean
#
#   my_comm[c(1, 5), colSums(my_comm[c(1, 5), ]) > 0]  # species
#                                                      # at 2 sites
#   as.matrix(my_euc)[1, c(2, 5)]     # site 1 to sites 2 and 5
#   as.matrix(my_bray)[1, c(2, 5)]
#
# Your turn: fish; call them fish_bray and fish_euc; compare
# site 1 with sites 2 and 22




invisible(NULL)


# ---- 3 Run the NMDS --------------------------------------
# EXAMPLE
#   set.seed(42)                                  # same starts
#   my_nmds <- metaMDS(my_comm, distance = "bray",
#                      k = 2, trymax = 100)       # 2-D, 100 tries
#   my_nmds
#   my_nmds$stress
#   stressplot(my_nmds)                           # Shepard diagram
#
# Your turn: call it fish_nmds




invisible(NULL)


# ---- 4 How many dimensions? ------------------------------
# EXAMPLE
#   set.seed(42)
#   my_k1 <- metaMDS(my_comm, distance = "bray", k = 1,
#                    trymax = 50, trace = 0)      # trace = 0: quiet
#   c(k1 = my_k1$stress, k2 = my_nmds$stress)
#
# Your turn: nmds_k1 and nmds_k3; compare k = 1, 2 and 3




invisible(NULL)


# ---- 5 The map -------------------------------------------
# EXAMPLE
#   my_sites <- as_tibble(scores(my_nmds, display = "sites")) %>%
#     bind_cols(my_env)                           # add site info
#   my_spp <- as_tibble(scores(my_nmds, display = "species"),
#                       rownames = "species")
#
#   ggplot(my_sites, aes(NMDS1, NMDS2)) +
#     geom_text(data = my_spp, aes(label = species),
#               colour = "grey55") +
#     geom_point(aes(colour = group)) +
#     geom_text_repel(aes(label = site)) +
#     coord_fixed()                               # don't stretch
#
# Your turn: call them nmds_df and spp_df; colour by reach




invisible(NULL)


# ---- 6 Cluster analysis ----------------------------------
# EXAMPLE
#   my_clust <- hclust(my_bray, method = "average")
#   plot(my_clust, hang = -1)                     # dendrogram
#   rect.hclust(my_clust, k = 3)                  # box 3 groups
#
#   my_sites <- my_sites %>%
#     mutate(cluster = factor(cutree(my_clust, k = 3)))
#   table(my_sites$cluster, my_sites$group)
#
# Your turn: call it fish_clust; add cluster to nmds_df and
# table it against reach




invisible(NULL)


# ---- 7 PERMANOVA and dispersion --------------------------
# EXAMPLE
#   set.seed(42)
#   adonis2(my_comm ~ group, data = my_env,
#           permutations = 999)                   # PERMANOVA
#
#   my_disp <- betadisper(my_bray, my_env$group)  # spread
#   set.seed(42)
#   permutest(my_disp, permutations = 999)
#   boxplot(my_disp)
#
#   set.seed(42)
#   anosim(my_bray, my_env$group, permutations = 999)
#
# Your turn: fish ~ reach; call the dispersion fish_disp




invisible(NULL)


# ---- 8 Environment on the map ----------------------------
# EXAMPLE
#   set.seed(42)
#   my_envfit <- envfit(my_nmds, my_env %>% select(x1:x5),
#                       permutations = 999)
#   my_envfit
#
#   plot(my_nmds, display = "sites")
#   plot(my_envfit, p.max = 0.05)                 # p < 0.05 only
#
# Your turn: the columns das to dbo; call it fish_envfit




invisible(NULL)


# ---- 9 PERMANOVA on oxygen - you write this one ----------
# No example. Same as the adonis2() line in section 7, with
# oxy as the predictor.




invisible(NULL)


# ---- 10 The final figure ---------------------------------
dir.create("figures", showWarnings = FALSE)   # makes the folder if it is missing
# EXAMPLE
#   my_arrows <- as_tibble(scores(my_envfit, "vectors") * 1.3,
#                          rownames = "var") %>%
#     filter(my_envfit$vectors$pvals < 0.05)      # significant only
#
#   ggplot(my_sites, aes(NMDS1, NMDS2)) +
#     geom_point(aes(colour = cluster), size = 2.5) +
#     geom_text_repel(aes(label = site), size = 3) +
#     geom_segment(data = my_arrows,
#                  aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
#                  arrow = arrow(length = unit(0.2, "cm"))) +
#     geom_text_repel(data = my_arrows, aes(label = var),
#                     colour = "grey30") +
#     labs(x = "NMDS1", y = "NMDS2", colour = "Cluster",
#          caption = "Bray-Curtis, stress = 0.xx") +
#     coord_fixed() +
#     theme_classic()
#
#   ggsave("figures/my_nmds.pdf", width = 7, height = 5)
#
# Your turn: nmds_df and env_arrows; put your real stress in
# the caption; save as figures/21_nmds_map.pdf




invisible(NULL)
