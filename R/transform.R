#' Select all species of a Mammal family
#'
#' @description
#' This function selects all the species of a Mammal family (argument `family`).
#' `wildfinder-mammals_list.csv` stored in `data/wildfinder/`.
#'
#' @param x a `tibble` (or `data.frame`). The output of [read_sp_list()].
#'
#' @param family a `character`. The name of a Mammal family (or several) to
#'   subset.
#'
#' @return A `tibble` with the following three columns: `species_id`,
#' `sci_name`, and `family`.
#'
#' @importFrom rlang .data
#' @export

select_species <- function(x, family = NULL) {
  if (missing(x)) {
    stop("Argument 'x' is required", call. = FALSE)
  }

  if (!is.data.frame(x)) {
    stop("Argument 'x' must be a data.frame", call. = FALSE)
  }

  ## Filter family(ies) ----

  if (!is.null(family)) {
    if (!is.character(family) || length(family) != 1) {
      stop("Argument 'family' must be character of length 1", call. = FALSE)
    }

    if (!("family" %in% colnames(x))) {
      stop("The column 'family' is absent from 'x'", call. = FALSE)
    }

    x <- x |>
      dplyr::filter(.data$family == {{ family }})
  }

  ## Select columns ----

  x |>
    dplyr::select("species_id", "sci_name", "family")
}


#' Join the three tables of WildFinder
#'
#' @description
#' This function adds the ecoregions information to the species list by joining
#' the three WildFinder tables.
#'
#' @param x a `tibble` (or `data.frame`). The output of [read_sp_list()].
#'
#' @param y a `tibble` (or `data.frame`). The output of [read_sp_eco()].
#'
#' @param z a `tibble` (or `data.frame`). The output of [read_eco_list()].
#'
#' @return A `tibble` with the following two columns: `sci_name` and
#' `ecoregion`.
#'
#' @export

add_ecoregions <- function(x, y, z) {
  ## Check args ----

  if (missing(x)) {
    stop("Argument 'x' is required", call. = FALSE)
  }

  if (!is.data.frame(x)) {
    stop("Argument 'x' must be a data.frame", call. = FALSE)
  }

  if (missing(y)) {
    stop("Argument 'y' is required", call. = FALSE)
  }

  if (!is.data.frame(y)) {
    stop("Argument 'y' must be a data.frame", call. = FALSE)
  }

  if (missing(z)) {
    stop("Argument 'z' is required", call. = FALSE)
  }

  if (!is.data.frame(z)) {
    stop("Argument 'z' must be a data.frame", call. = FALSE)
  }

  x |>
    dplyr::left_join(y, by = "species_id") |>
    dplyr::left_join(z, by = "ecoregion_id") |>
    dplyr::select("sci_name", "ecoregion")
}


#' Count ecoregions by species
#'
#' @description
#' This function counts the number of distinct ecoregions per species.
#'
#' @param x a `tibble` (or `data.frame`). The output of [add_ecoregions()].
#'
#' @return A `tibble` with the following two columns: `sci_name` and
#' `n_ecoregions`.
#'
#' @importFrom rlang .data
#' @export

count_ecoregions <- function(x) {
  ## Check args ----

  if (missing(x)) {
    stop("Argument 'x' is required", call. = FALSE)
  }

  if (!is.data.frame(x)) {
    stop("Argument 'x' must be a data.frame", call. = FALSE)
  }

  x |>
    dplyr::group_by(.data$sci_name) |>
    dplyr::summarise(n_ecoregions = dplyr::n_distinct(.data$ecoregion)) |>
    dplyr::arrange(dplyr::desc(.data$n_ecoregions))
}
