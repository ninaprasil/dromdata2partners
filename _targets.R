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

  # Make sampling map
  tar_target(name = map_path, command = mrs_map(data_mrs), format = "file"),

  #extract date min
  tar_target(name = date_min_clean, command = date_min(data_mrs)),

  #extract date max
  tar_target(name = date_max_clean, command = date_max(data_mrs)),

  #extract city name
  tar_target(name = ville, command = city(data_mrs)),

  # Count the number of distinct species per site
  tar_target(name = df_sp_per_site, command = nb_sp_per_site(data_mrs)),

  # Count the number of distinct species per spygen
  tar_target(name = df_sp_per_spygen, command = nb_sp_per_spygen(data_mrs)),

  # Plot the number of distinct species per spygen
  tar_target(
    name = fig_sp_per_spygen,
    command = plot_sp_per_spygen(df_sp_per_spygen)
  ),

  #select top 5 families in each site and display frequency
  tar_target(name = top_5_par_site, command = select_top_5_mrs(data_mrs)),

  tar_target(name = tableau_gt, command = table_top_5_mrs(top_5_par_site)),

  tar_target(
    name = final_report,
    command = quarto::quarto_render("rapport_tro_bo.qmd")
  )
)
