#' Download WWF WildFinder dataset
#'
#' @description
#' This function downloads one specific file of the WWF WildFinder dataset
#' (World Wildlife Fund 2006) hosted on the GitHub repository
#' <https://github.com/rdatatoolbox/datarepo/>.
#' The file won't be downloaded if already exists locally (except if
#' `overwrite = TRUE`).
#'
#' The `.csv` file will be saved in path (default `data/wildfinder/`).
#'
#' The folder `data/wildfinder/` will be created if required.
#'
#' @param filename a `character` of length 1. The name of the csv file to
#'   download. Possible values:
#'   - `wildfinder-ecoregions_list.csv`
#'   - `wildfinder-ecoregions_species.csv`
#'   - `wildfinder-mammals_list.csv`
#'
#' @param path a `string`. The name of the directory used to save the csv file.
#'   Default is `data/wildfinder/`.
#'
#' @return No return value.
#'
#' @export
#'
#' @references
#' World Wildlife Fund (2006) WildFinder: Online database of species
#' distributions. Version Jan-06.
#' URL: <https://www.worldwildlife.org/pages/wildfinder-database>.
#'
#' @examples
#' dl_wildfinder_data(filename = "wildfinder-mammals_list.csv")

dl_wildfinder_data <- function(
  url,
  path = here::here("data", "wildfinder")
) {
  # Create destination directory ----
  dir.create(path, showWarnings = FALSE, recursive = TRUE)

  # Extract file name from URL ----
  filename <- basename(url)

  # Build local file path ----
  dest_file <- file.path(path, filename)

  # Download file ----
  utils::download.file(
    url = url,
    destfile = dest_file,
    mode = "wb"
  )

  invisible(dest_file)
}

#' To document

build_full_url <- function(filename) {
  paste0(
    "https://raw.githubusercontent.com/rdatatoolbox/",
    "datarepo/main/data/wildfinder/",
    filename
  )
}
