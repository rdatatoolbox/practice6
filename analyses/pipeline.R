## Attach required packages ----

library(targets)
library(tarchetypes)
library(ggplot2)

## Load Project R Functions ----

tar_source()

list(
  ### Build file URL ----

  tar_target(
    sp_list_url,
    build_full_url("wildfinder-mammals_list.csv"),
    format = "url"
  ),

  tar_target(
    eco_list_url,
    build_full_url("wildfinder-ecoregions_list.csv"),
    format = "url"
  ),

  tar_target(
    eco_sp_url,
    build_full_url("wildfinder-ecoregions_species.csv"),
    format = "url"
  ),

  ### Download files ----

  tar_target(
    sp_list_file,
    dl_wildfinder_data(sp_list_url),
    format = "file"
  ),

  tar_target(
    eco_list_file,
    dl_wildfinder_data(eco_list_url),
    format = "file"
  ),

  tar_target(
    eco_sp_file,
    dl_wildfinder_data(eco_sp_url),
    format = "file"
  ),

  ### Read data ---

  tar_target(
    sp_list_data,
    read_sp_list(sp_list_file)
  ),

  tar_target(
    eco_list_data,
    read_eco_list(eco_list_file)
  ),

  tar_target(
    eco_sp_data,
    read_sp_eco(eco_sp_file)
  ),

  ### Select Ursidae species ----

  tar_target(
    sp_list_data_ursidae,
    select_species(sp_list_data, family = "Ursidae")
  ),

  ### Merge tables ----

  tar_target(
    full_data,
    add_ecoregions(sp_list_data_ursidae, eco_sp_data, eco_list_data)
  ),

  ### Count ecoregions by species ----

  tar_target(
    count_data,
    count_ecoregions(full_data)
  ),

  ### Create barplot ----

  tar_target(
    barplot,
    plot_counts(count_data)
  ),

  ### Make report ----

  tar_quarto(report, "index.qmd")
)
