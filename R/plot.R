#' Barplot of the number of ecoregions by species
#'
#' @description
#' This function plots a barplot of the number of distinct ecoregions per
#' species using the package [`ggplot2`].
#'
#' @param x a `tibble` (or `data.frame`). The output of [count_ecoregions()].
#'
#' @return A `ggplot` object.
#'
#' @importFrom rlang .data
#' @importFrom ggplot2 ggplot aes geom_bar coord_flip theme_bw labs
#' @export

plot_counts <- function(x) {
  ## Check args ----

  if (missing(x)) {
    stop("Argument 'x' is required", call. = FALSE)
  }

  if (!is.data.frame(x)) {
    stop("Argument 'x' must be a data.frame", call. = FALSE)
  }

  ggplot(
    data = x,
    aes(
      x = stats::reorder(.data$sci_name, .data$n_ecoregions),
      y = .data$n_ecoregions
    )
  ) +
    geom_bar(stat = "identity") +
    coord_flip() +
    theme_bw() +
    labs(y = "Number of distinct ecoregions", x = "")
}


#' Save a ggplot2 object
#'
#' @description
#' This function a [`ggplot2`] object.
#'
#' @param path a character of length 1. The full path of the file name to save.
#' @param plot a [`ggplot2`] object.
#'
#' @return The full path of the file name
#'
#' @importFrom ggplot2 ggsave
#' @export

save_plot <- function(path, plot) {
  ggsave(path, plot)
  path
}
