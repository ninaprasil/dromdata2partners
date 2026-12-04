

#' Title Function for data selection
#'
#' @param data
#'
#' @returns data_mrs
#'
#' @export
#' @examples

select_mrs_data <- function(data) {

  #data = targets::tar_read("raw_edna")

  data_mrs <- data |> 
    dplyr::filter(year == 2024) |> 
    dplyr::filter(quartier_maritime == "Marseille") |> 
    dplyr::filter(rank == "SPECIES") |> 
    dplyr::select(spygen_code, scientific_name, date, order, family, quartier_maritime, site, latitude_start_DD, longitude_start_DD, method, depth_sampling_mean_tc)

  return(data_mrs)
}
