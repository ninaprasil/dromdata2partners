# Load targets
library(targets)

tar_source()

# Initialise targets

list(
  # Make the workflow depend on raw data files
  tar_target(
    name = raw_data_file,
    command = here::here("data", "assignations_clean-data_v2026-05-21.RData"),
    format = "file"
  ),

  # Read data
  tar_target(name = raw_edna, command = get(load(raw_data_file))), #load charge object name, use 'get' for access

  # Select species data from Marseille in 2024
  tar_target(name = data_mrs, command = select_mrs_data(raw_edna)),

  #select top 5 families in each site and display frequency
  tar_target(name = top_5_par_site, command = select_top_5_mrs(data_mrs)),

  tar_target(name = tableau_gt, command = table_top_5_mrs(top_5_par_site))
)
