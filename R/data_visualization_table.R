#' Fonction 1 : Selectionner les 5 familles majoritaires par site
#'
#' @param data_mrs Dataframe contenant les données brutes
#' @returns Un tibble contenant le top 5 des familles par site (`top_5_par_site`)
#' @export
select_top_5_mrs <- function(data_mrs) {
  # Étape 1 : Obtenir le nombre total de filtres uniques par site
  total_filtres_site <- data_mrs |>
    dplyr::distinct(site, spygen_code) |>
    dplyr::count(site, name = "total_filters")

  # Étape 2 : Compter le nombre de filtres par famille et par site
  presence_familles <- data_mrs |>
    dplyr::distinct(site, spygen_code, family) |>
    dplyr::count(site, family, name = "n_filters_family") |>
    dplyr::left_join(total_filtres_site, by = "site") |>
    dplyr::mutate(
      freq = (n_filters_family / total_filters) * 100,
      valeur_Cellule = sprintf(
        "%d / %d (%.1f%%)",
        n_filters_family,
        total_filters,
        freq
      )
    )

  # Étape 3 : Extraire le top 5 par site
  top_5_par_site <- presence_familles |>
    dplyr::group_by(site) |>
    dplyr::arrange(dplyr::desc(n_filters_family), .by_group = TRUE) |>
    dplyr::slice_head(n = 5) |>
    dplyr::ungroup()

  # On renvoie explicitement le résultat
  return(top_5_par_site)
}


######################################################

#' Fonction 2 : Réaliser le tableau gt à partir du top 5
#'
#' @param top_5_par_site Le tibble contenant le top 5 (provenant de la Fonction 1)
#' @returns Un objet gt formaté
#' @export
table_top_5_mrs <- function(top_5_par_site) {
  # L'argument s'appelle ici pareil pour la clarté

  # Le tableau gt utilise directement la variable d'entrée
  tableau_gt <- top_5_par_site |>
    dplyr::select(site, family, n_filters_family, total_filters, freq) |>
    gt::gt(groupname_col = "site") |>
    gt::tab_header(
      title = "Top 5 des familles majoritaires par site d'échantillonnage"
    ) |>
    gt::cols_label(
      family = "Famille",
      n_filters_family = "Nombre d'apparition dans les filtres",
      total_filters = "Nombre total de filtres",
      freq = "Fréquence d'apparition dans les filtres (%)"
    ) |>
    gt::fmt_number(
      columns = freq,
      decimals = 0
    ) |>
    # 1. Mettre le titre en gras
    gt::tab_style(
      style = gt::cell_text(weight = "bold"),
      locations = gt::cells_title(groups = "title")
    ) |>
    # 2. Mettre les en-têtes de colonnes en gras
    gt::tab_style(
      style = gt::cell_text(weight = "bold"),
      locations = gt::cells_column_labels()
    ) |>
    # 3. Mettre les noms de site en italique, gras et centrés
    gt::tab_style(
      style = gt::cell_text(
        style = "italic",
        weight = "bold",
        align = "center"
      ),
      locations = gt::cells_row_groups()
    ) |>
    gt::as_raw_html()

  return(tableau_gt)
}
