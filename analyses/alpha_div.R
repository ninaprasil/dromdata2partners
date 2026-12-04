library(vegan)
library(dplyr)
library(tidyr)
library(ggplot2)

alpha_div <- lapply(names(df_taxon), function(x) {

  mat <- as.matrix(df_taxon[[x]])

  richness <- vegan::specnumber(t(mat))

  data.frame(
    site = names(richness),
    richness = as.numeric(richness),
    taxonomic_level = x
  )
})



alpha_div <- lapply(names(df_taxon), function(x) {

  mat <- as.matrix(df_taxon[[x]])

  richness <- vegan::specnumber(t(mat))

  data.frame(
    site = names(richness),
    richness = as.numeric(richness)
  )
})

names(alpha_div) <- names(df_taxon)

ggplot(, aes(x = site, y = richness)) +
  geom_col() +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +
  labs(x = "Site", y = "Species richness")







alpha_div(taxonomic_level=df_taxon$family)
alpha_div <- dplyr::bind_rows(alpha_div)
library(ggplot2)
ggplot(alpha_div, aes(x = taxonomic_level, y = richness,
                      fill = taxonomic_level)) +
  geom_boxplot(alpha = 0.7) +
  geom_jitter(width = 0.15, alpha = 0.5) +
  theme_bw() +
  labs(
    x = "Taxonomic level",
    y = "Taxonomic richness",
    title = "Alpha diversity across taxonomic levels"
  ) +
  theme(
    legend.position = "none",
    axis.text = element_text(size = 11),
    axis.title = element_text(size = 12)
  )