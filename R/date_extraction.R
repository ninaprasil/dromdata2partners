
#' date_min
#' 
#' Extrait la date la plus ancienne de la colonne date
#'
#' @param data data set déjà filtrer pour les sites et périodes voulues 
#'
#' @returns la date la plus ancienne
#'
#' @export
#' @examples date_min (data_mrs) 
#'


date_min <- function (data){
min <- min(data$date, na.rm=TRUE)
date_min_clean <- format(x = lubridate::ymd(min),
    format = "%d %B %Y")
  return (date_min_clean)
}


#' date max
#' 
#' Extrait la date la plus récente de la colonne date 
#'
#' @param data dataset avec le site et la date déjà nettoyé 
#'
#' @returns date_max_clean
#'
#' @export
#' @examples


date_max <- function (data){
  max <- max(data$date, na.rm=TRUE)
date_max_clean <- format(x = lubridate::ymd(max),
    format = "%d %B %Y")
  return (date_max_clean)
}

#' Donne la ville de travail automatiquement
#'
#' @param data jeu de donnée déjà filtré 
#'
#' @returns
#'
#' @export
#' @examples

city <- function (data){
  ville <- unique(data$quartier_maritime)
  return(ville)
}