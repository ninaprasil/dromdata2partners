# Initialise compendium structure
dir.create(here::here("data"))
dir.create(here::here("outputs"))
dir.create(here::here("R"))
dir.create(here::here("analyses"))
dir.create(here::here("documents"))

file.create(here::here('.here'))

# Initialise working environment
devtools::load_all()

# Initialise targets
# file.create(here::here('_targets.R')) #Only once at the beginning of the project (by one person)

targets::tar_make()

targets::tar_visnetwork()

# Visualise quarto
#quarto::quarto_render("rapport_tro_bo.qmd") #now included as target !
