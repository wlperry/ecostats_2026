# ==========================================================
# Homework 8 GUIDE - the whole analysis, start to finish,
# on MADE-UP data with made-up names.
#
# This script runs as it is: run it first and watch each step.
# Then copy it into scripts/hw8_penguins.R and swap the names:
#
#   here                 ->  in your homework
#   my_data              ->  penguins
#   group                ->  species
#   sex                  ->  sex
#   len_1, len_2, len_3  ->  bill_length_mm, bill_depth_mm,
#                            flipper_length_mm
#   weight               ->  body_mass_g
#
# The Part numbers match the homework page. The numbers you
# get here mean NOTHING: the data are invented.
# ==========================================================

# ---- Libraries -------------------------------------------
library(vegan)          # rda(), scores(), adonis2(), betadisper()
library(pairwiseAdonis) # pairwise.adonis()  (GitHub, see the homework page)
library(emmeans)        # emmeans(), mvcontrast()
library(multcompView)   # multcompLetters()
library(psych)          # pairs.panels(), skew()
library(tidyverse)

set.seed(42)   # permutation tests are random; this fixes your numbers


# ---- Made-up data (DELETE this block in your homework) ---
# 3 groups x 40 animals. In your homework this whole block is
# replaced by ONE read_csv() line (Part 1).
my_data <- tibble(
  group = rep(c("grp_A", "grp_B", "grp_C"), each = 40),
  sex   = rep(c("female", "male"), times = 60),
  year  = sample(2007:2009, 120, replace = TRUE),
  body  = exp(rnorm(120, 3, 0.08)) * ifelse(sex == "male", 1.08, 1)
) %>%
  mutate(len_1  = body * rnorm(120, 1.0, 0.03) * ifelse(group == "grp_B", 1.15, 1),
         len_2  = body * rnorm(120, 0.5, 0.02) * ifelse(group == "grp_C", 0.85, 1),
         len_3  = body * rnorm(120, 5.0, 0.10),
         weight = body^3 * rnorm(120, 0.15, 0.01)) %>%
  select(-body)


# ---- Part 1 · Read and sort the columns ------------------
# In your homework:
#   my_data <- read_csv("data/my_file.csv") %>%
#     mutate(group = factor(group))
my_data <- my_data %>%
  mutate(group = factor(group))

count(my_data, group)

# Only MEASUREMENTS go in a PCA. Leave out the labels (group,
# sex) and anything that is not a trait (year).
my_traits <- my_data %>%
  select(len_1, len_2, len_3, weight)


# ---- Part 2 · Look first, then log -----------------------
round(sapply(my_traits, skew), 2)      # skew BEFORE

my_log <- log(my_traits)                # log every trait
round(sapply(my_log, skew), 2)          # skew AFTER

pairs.panels(my_log, gap = 0, ellipses = FALSE, pch = ".")


# ---- Part 3 · PCA of the logged traits -------------------
my_rda <- rda(my_log, scale = TRUE)
summary(eigenvals(my_rda))                            # % per axis
scores(my_rda, display = "species", choices = 1:2)    # loadings


# ---- Part 4 · Size on its own ----------------------------
# one-way ANOVA on weight, then letters
my_weight_aov <- aov(weight ~ group, data = my_data)
summary(my_weight_aov)

emmeans(my_weight_aov, ~ group) %>%
  multcomp::cld(Letters = letters)


# ---- Part 5 · Remove size: a shape PCA -------------------
# 5a. log the LENGTHS only (no weight: it grows with length cubed)
my_lengths_log <- log(my_data %>% select(len_1, len_2, len_3))

# 5b. each animal's overall size = the mean of its log lengths
my_size <- rowMeans(my_lengths_log)

# 5c. shape = each log length minus that animal's size
my_shape <- my_lengths_log - my_size

# 5d. PCA on shape
my_shape_rda <- rda(my_shape, scale = TRUE)
summary(eigenvals(my_shape_rda))
scores(my_shape_rda, display = "species", choices = 1:2)


# ---- Part 6 · Do the groups differ in shape? -------------
# 6a. scores on PC1 and PC2, with group and sex added back
my_shape_scores <- scores(my_shape_rda, display = "sites",
                          choices = 1:2, scaling = 1) %>%
  as_tibble() %>%
  mutate(group = my_data$group, sex = my_data$sex)

# 6b. ONE test, both axes together
my_shape_manova <- manova(cbind(PC1, PC2) ~ group, data = my_shape_scores)
summary(my_shape_manova, test = "Pillai")

# 6c. which pairs differ? a 2-D F test for every pair
my_shape_lm  <- lm(cbind(PC1, PC2) ~ group, data = my_shape_scores)
my_shape_emm <- emmeans(my_shape_lm, ~ group | rep.meas)
my_shape_pairs <- mvcontrast(my_shape_emm, "pairwise",
                             mult.name = "rep.meas", adjust = "holm")
my_shape_pairs

# 6d. letters: groups that share a letter do not differ
my_shape_letters <- my_shape_pairs %>%
  as_tibble() %>%
  mutate(contrast = str_remove_all(contrast, " ")) %>%
  select(contrast, p.value) %>%
  deframe() %>%
  multcompLetters()
my_shape_letters$Letters


# ---- Part 7 · PERMANOVA on shape -------------------------
my_dist <- vegdist(scale(my_shape), method = "euclidean")

adonis2(my_dist ~ group, data = my_data, permutations = 999)

# the catch: do the groups differ in SPREAD?
permutest(betadisper(my_dist, my_data$group))

# which pairs differ? (read p.adjusted, not the sig column)
pairwise.adonis(scale(my_shape), my_data$group,
                sim.method = "euclidean", p.adjust.m = "holm")


# ---- Part 8 · Is the sex difference just size? -----------
# scores from the Part 3 PCA (size still in)
my_log_scores <- scores(my_rda, display = "sites",
                        choices = 1:2, scaling = 1) %>%
  as_tibble() %>%
  mutate(group = my_data$group, sex = my_data$sex)

# the same two-way MANOVA on both: compare the sex Pillai
summary(manova(cbind(PC1, PC2) ~ group * sex, data = my_log_scores),
        test = "Pillai")
summary(manova(cbind(PC1, PC2) ~ group * sex, data = my_shape_scores),
        test = "Pillai")


# ---- Part 9 · The final figure ---------------------------
# group means and SEs on both axes, plus a label position
# pushed out from (0, 0) so it never sits on the cross.
# Change 0.25 to move the labels further out or closer in.
my_means <- my_shape_scores %>%
  group_by(group) %>%
  summarize(pc1 = mean(PC1), pc1_se = sd(PC1) / sqrt(n()),
            pc2 = mean(PC2), pc2_se = sd(PC2) / sqrt(n())) %>%
  mutate(letter  = my_shape_letters$Letters[as.character(group)],
         angle   = atan2(pc2, pc1),
         label_x = pc1 + 0.25 * cos(angle),
         label_y = pc2 + 0.25 * sin(angle))

ggplot(my_means, aes(pc1, pc2, colour = group)) +
  geom_hline(yintercept = 0, colour = "grey85") +
  geom_vline(xintercept = 0, colour = "grey85") +
  geom_point(data = my_shape_scores, aes(PC1, PC2), alpha = 0.3) +
  geom_segment(aes(xend = label_x, yend = label_y)) +
  geom_errorbar(aes(ymin = pc2 - pc2_se, ymax = pc2 + pc2_se),
                width = 0, linewidth = 1) +
  geom_errorbar(aes(xmin = pc1 - pc1_se, xmax = pc1 + pc1_se),
                width = 0, linewidth = 1, orientation = "y") +
  geom_point(aes(fill = group), shape = 21, size = 4, colour = "black") +
  geom_label(aes(label_x, label_y, label = paste0(group, " (", letter, ")")),
             fill = "white") +
  labs(x = "Shape PC1 (xx%): high = what?",
       y = "Shape PC2 (xx%): high = what?",
       caption = "Means ± 1 SE, size removed. Groups sharing a letter do not differ (MANOVA pairwise F, Holm).") +
  coord_equal() +
  theme_classic() +
  theme(legend.position = "none")

ggsave("figures/my_figure.pdf", width = 7, height = 5)
