# Load targets
librar(targets)

tar_source()

# Initialise targets

list(
  # Make the workflow depend on raw data files
  tar_target(name = raw_data_file, command = here::here("data", "assignations_clean-data_v2026-05-21.RData"), 
             format = "file")


)
