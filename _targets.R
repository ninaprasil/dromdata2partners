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

  # Select data from 2024
  tar_target(
    name = edna_2024,
    command = here::here(raw_data_file |> filter(year == 2024))
  )
)
