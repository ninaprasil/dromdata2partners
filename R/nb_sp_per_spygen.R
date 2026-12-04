#' Count species per spygen
#'
#' @description
#' This function counts the number of distinct species per spygen
#'
#' @param data_mrs a `data.frame`. The output of [select_mrs_data()].
#'
#' @return A `data.frame` with the following two columns: `spygen` and
#' `n_species`.

nb_sp_per_spygen <- function(df) {
  # df <- targets::tar_read("data_mrs")

  df_sp_per_spygen <- aggregate(data = df, scientific_name ~ spygen_code, 
    FUN = function(x) length(unique(x)))
  colnames(df_sp_per_spygen) <- c("spygen", "n_species")

  return(df_sp_per_spygen)
}