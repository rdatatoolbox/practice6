#' Read species list file - WWF WildFinder
#'
#' @description
#' This function reads the WWF WildFinder `csv` file named
#' `wildfinder-mammals_list.csv` stored in `data/wildfinder/`.
#'
#' @param file a character of length 1. The path to the csv file.
#'
#' @return A `tibble` with 4,936 rows (species) and 8 variables describing
#' species.
#'
#' @export

read_sp_list <- function(
  file = here::here("data", "wildfinder", "wildfinder-mammals_list.csv")
) {
  suppressMessages(
    readr::read_csv(file)
  )
}


#' Read ecoregions list file - WWF WildFinder
#'
#' @description
#' This function reads the WWF WildFinder `csv` file named
#' `wildfinder-ecoregions_list.csv` stored in `data/wildfinder/`.
#'
#' @param file a character of length 1. The path to the csv file.
#'
#' @return A `tibble` with 798 rows (ecoregions) and 4 variables describing
#' ecoregions.
#'
#' @export

read_eco_list <- function(
  file = here::here("data", "wildfinder", "wildfinder-ecoregions_list.csv")
) {
  suppressMessages(
    readr::read_csv(file)
  )
}


#' Read ecoregions-species file - WWF WildFinder
#'
#' @description
#' This function reads the WWF WildFinder `csv` file named
#' `wildfinder-ecoregions_species.csv` stored in `data/wildfinder/`.
#'
#' @param file a character of length 1. The path to the csv file.
#'
#' @return A `tibble` with 350,045 rows (ecoregion-species) and 2 variables.
#' This table is used to merge the two other `tibble`.
#'
#' @export

read_sp_eco <- function(
  file = here::here("data", "wildfinder", "wildfinder-ecoregions_species.csv")
) {
  suppressMessages(
    readr::read_csv(file)
  )
}
