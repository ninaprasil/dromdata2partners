#' Count species per site
#'
#' @description
#' This function counts the number of distinct species per site
#'
#' @param df a `data.frame`. The output of [...()].
#'
#' @return A `data.frame` with the following two columns: `site` and
#' `n_species`.

nb_sp_per_site <- function(df) {
  df_sp_per_site <- aggregate(data = df, species ~ site, 
    FUN = function(x) length(unique(x)))
  colnames(df_sp_per_site) <- c("site", "n_species")

  return(df_sp_per_site)
}