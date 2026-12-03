# Full Research compendium
#
# Author: Jane Doe
# Date: 2026/11/30

# Setup project ----

## Install 'renv' packages ----
renv::restore()


# Run project ----

## Create subfolders ----
dir.create(
  here::here("data", "wildfinder"),
  showWarnings = FALSE,
  recursive = TRUE
)

dir.create(
  here::here("figures"),
  showWarnings = FALSE
)

## Setup targets ----
targets::tar_config_set(
  script = file.path("analyses", "pipeline.R"),
  store = file.path("outputs", "targets")
)

## Run targets pipeline ----
targets::tar_make()

## Visualize pipeline ----
# targets::tar_visnetwork()
