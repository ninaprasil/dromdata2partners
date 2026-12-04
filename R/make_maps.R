#' Title Make maps for Marseille sampling
#'
#' @returns a png displaong the map
#'
#' @export
#' @examples


mrs_map <- function(data_mrs) {

  library(ggplot2)

  # targets::tar_load("data_mrs")

  landmask <- sf::read_sf("./data/LandmaskA.shp") |>
    sf::st_transform(., crs = 2154)

  # In the Med Sea
  mpa_med <- sf::read_sf(
    "./data/protectionMed_fr_modif_team_MARBEC_v2024.gpkg" ) |>
    sf::st_transform(., crs = 2154) |>
    dplyr::filter(name %in% c("Calanques"))

  sites_edna <- data_mrs |>
    dplyr::distinct(site, method, .keep_all = TRUE) |>
    sf::st_as_sf(coords = c("longitude_start_DD", "latitude_start_DD"), crs = 4326) |>
    dplyr::select(site, method) |>
    dplyr::filter(method != "surface_boat_transect")

  mpa_med <- mpa_med |>
    dplyr::select(Fully, geom)

  plot_marseille <- ggplot() +

    # MPA — fill mapped to its own protection level variable
    geom_sf(data = mpa_med, aes(fill = Fully)) +
    scale_fill_manual(
      values = c("#dce9f0", "lightskyblue3"),
      name = "MPA protection level"
    ) +
    
    # Landmarks
    geom_sf(data = landmask, fill = "grey90", col = "black") +

    # Sampling location — fill mapped to its own protection level variable
    geom_sf(
      data  = sites_edna,
      shape = 21,
      color = "black",
      fill  = "indianred",
      size = 4
    ) +
    theme_bw() +

    # Define bounding box coordinates
    coord_sf(
      xlim = c(878800, 898200),
      ylim = c(6230500, 6248600),
      expand = FALSE
    ) +
    # Set graphical parameters
    labs(title = "Marseille") +
    theme(
      plot.title = element_text(size = 20),
      legend.position = "none",
      axis.text.x = element_text(size = 12),
      axis.text.y = element_text(size = 12)
    ) +
    guides(size = guide_legend(title.position = "top", title.hjust = 0.5)) +
    ggspatial::annotation_scale(
      location = "br",
      height = unit(0.3, "cm"),
      line_width = 1,
      text_cex = 1.2
    ) +
    ggspatial::annotation_north_arrow(
      location = "tl",
      height = unit(0.7, "cm"),
      width = unit(0.7, "cm")
    )

  #plot_marseille

  # Export map as png
  file_name <- c("./outputs/01_monitoring-map_eDNA_Marseille.png")

  ggsave(
    plot_marseille,
    filename = file_name
  )
  
  return(file_name)

}
