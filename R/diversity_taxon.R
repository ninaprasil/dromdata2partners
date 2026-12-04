
#' Title
#'
#' @param data
#' @param taxon
#' @param site
#'
#' @returns
#'
#' @export
#' @examples
 
presenceDNA <- function(data, 
                         taxon = taxons, 
                         site = "site") {

  df_sp <- data |>
    dplyr::select(
      dplyr::all_of(c(site, taxon))
    ) |>
    dplyr::mutate(Present = 1) |>
    tidyr::pivot_wider(
      names_from = dplyr::all_of(taxon),
      values_from = Present,
      values_fn = max,
      values_fill = 0
    )
df_matrix <- t(df_sp)
  
col_names <- df_matrix [1,]
colnames(df_matrix) <- col_names
  df_matrix <- df_matrix[-1, ] 
  return(df_matrix)
}


#' Title
#'
#' @param data
#'
#' @returns
#'
#' @export
#' @examples df_taxon <- abundance_taxon(raw_data)
div_taxon <- function(data) {

  taxons <- c(
    order = "order",
    species = "scientific_name",
    family = "family"
  )

  df_taxon <- lapply(taxons, function(x) {
    presenceDNA(data, taxon = x)
  })

  return(df_taxon)
}

