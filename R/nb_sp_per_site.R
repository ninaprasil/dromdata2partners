#' Count species per site
#'
#' @description
#' This function counts the number of distinct species per site
#'
#' @param data_mrs a `data.frame`. The output of [select_mrs_data()].
#'
#' @return A `data.frame` with the following two columns: `site` and
#' `n_species`.

nb_sp_per_site <- function(df) {
  # df <- targets::tar_read("data_mrs")

  df_sp_per_site <- aggregate(data = df, scientific_name ~ site, 
    FUN = function(x) length(unique(x)))
  colnames(df_sp_per_site) <- c("site", "n_species")

  return(df_sp_per_site)
}
