#' Plot species per spygen
#'
#' @description
#' This function plots the number of distinct species per spygen
#'
#' @param df_sp_per_spygen a `data.frame`. The output of [nb_sp_per_spygen()].
#'
#' @return A barplot representing the number of distinct species per spygen,
#' with an horizontal line corresponding to its mean.

library(ggplot2)

plot_sp_per_spygen <- function(df) {
  
  df_clean <- df |>
    dplyr::arrange(n_species) |>
    dplyr::mutate(spygen = factor(spygen, levels = unique(spygen)))
  
  fig_sp_per_spygen <- ggplot(df_clean, aes(x = spygen, y = n_species)) +
    geom_col(fill = "steelblue4") +
    geom_hline(
        yintercept = mean(df_clean$n_species), 
        colour = "darkred"
        ) +
    labs(
        x = "filtre",
        y = "nombre d'espèces"
    ) +
    theme(
        axis.text.x = element_blank(), 
        axis.ticks.x = element_blank(),
        panel.grid.minor = element_blank()
        ) 
  
  return(fig_sp_per_spygen)
}