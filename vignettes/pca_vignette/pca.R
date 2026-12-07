# =====================================================================
# Principal Component Analysis
# Ecological Statistics — vignette script
#
# Open your .Rproj first. This script expects the data file(s) in a
# data/ folder inside your project. Run it top to bottom; each
# '# ---- step-...' line matches a step on the vignette web page.
# =====================================================================


# ---- step-1-load ----
library(tidyverse)
library(janitor)      # clean_names()
library(psych)        # pairs.panels(), KMO()
library(factoextra)   # fviz_eig(), fviz_pca_var(), fviz_pca_biplot()

darlingtonia <- read_csv("data/darlingtonia.csv", show_col_types = FALSE) %>%
  clean_names()

darl_numeric <- darlingtonia %>%
  dplyr::select(where(is.numeric))

head(darl_numeric)



# ---- step-2-pairs ----
pairs.panels(darl_numeric, gap = 0, ellipses = FALSE, pch = ".")



# ---- step-2b-kmo ----
KMO(darl_numeric)$MSA



# ---- step-3-pca ----
darl_pca <- prcomp(darl_numeric, center = TRUE, scale. = TRUE)

summary(darl_pca)



# ---- step-4-eigen ----
eigenvalues <- darl_pca$sdev^2
round(eigenvalues, 2)



# ---- step-4b-scree ----
fviz_eig(darl_pca, addlabels = TRUE)



# ---- step-5-loadings ----
round(darl_pca$rotation[, 1:3], 2)



# ---- step-5b-var-plot ----
fviz_pca_var(darl_pca, col.var = "contrib", repel = TRUE)



# ---- step-6-biplot ----
fviz_pca_biplot(darl_pca,
                geom.ind = "point",
                habillage = darlingtonia$site,
                addEllipses = TRUE,
                col.var = "black",
                repel = TRUE)



# ---- step-7-scores ----
scores_df <- as_tibble(darl_pca$x) %>%
  mutate(site = darlingtonia$site)

pc1_aov <- aov(PC1 ~ site, data = scores_df)
summary(pc1_aov)



# ---- step-7b-means ----
scores_df %>%
  group_by(site) %>%
  summarise(mean_pc1 = mean(PC1), n = n())



pc1_tab <- summary(pc1_aov)[[1]]

