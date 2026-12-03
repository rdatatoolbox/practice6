# :mortar_board: Practice 5

[![License:
GPL-3](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://choosealicense.com/licenses/gpl-3.0/)


> [!IMPORTANT]  
> This project is the result of the Practice 4 of the training course
> [Reproducible Research in Computational Ecology](https://rdatatoolbox.github.io).


This project, developed during the training course
[Reproducible Research in Computational Ecology](https://rdatatoolbox.github.io),
aims to download the 
[WWF WildFinder](https://www.worldwildlife.org/pages/wildfinder-database) 
database (World Wildlife Fund 2006).


## Content

This project is structured as follow:

```
.
├─ .here                                      # Dummy file used to detect project root
├─ README.md                                  # Presentation of the project
├─ LICENSE.md                                 # License of the project
├─ DESCRIPTION                                # Project metadata
├─ data/                                      # Contains raw data
|  └─ wildfinder/                             # WWF WildFinder database
|     ├─ wildfinder-ecoregions_list.csv
|     ├─ wildfinder-ecoregions_species.csv
|     └─ wildfinder-mammals_list.csv
├─ outputs/                                   # Contains results
├─ figures/                                   # Contains figures
├─ analyses/                                  # Contains R scripts
|  └─ download-data.R                         # Script to download raw data
├─ R/                                         # Contains R functions (only)
|  └─ dl_wildfinder_data.R                    # Function to download WildFinder data
├─ index.qmd                                  # Quarto document
├─ index.html                                 # Output of the index.qmd
└─ make.R                                     # Script to run the project
```

> [!NOTE]  
> The folder **data/wildfinder/** is not present in this repository (listed in 
> the `.gitignore`) but we provide the code to locally download raw data.

## Installation

To install this compendium:

- [Fork](https://docs.github.com/en/get-started/quickstart/contributing-to-projects)
  this repository using the GitHub interface.
- Open [Positron](https://positron.posit.co/) and create a 
  **New Folder from Git** to clone your fork.


## Usage

Open this project in Positron and run `source("make.R")` to launch analyses. 

- Datasets will be saved in the `data/` directory


## License

This project is released under the 
[GPL-3](https://choosealicense.com/licenses/gpl-3.0/) license.


## Citation

> Doe J (2026) Download the WWF WildFinder database. URL: <https://github.com/rdatatoolbox/practice5>


## References

World Wildlife Fund (2006) WildFinder: Online database of species distributions. 
Version Jan-06. URL: https://www.worldwildlife.org/pages/wildfinder-database
