library(rFIA)
library(tidyverse)
library(here)

dir.create(here("results"), showWarnings = FALSE)

# Load the downloaded data if it isn't already in R
if (!exists("co")) co <- readFIA(here("data"), states = "CO")

# Trees per acre by species and year, for trees 5+ inches in diameter
live <- tpa(co, bySpecies = TRUE, treeType = "live", treeDomain = DIA >= 5) |>
  mutate(status = "Live")
dead <- tpa(co, bySpecies = TRUE, treeType = "dead", treeDomain = DIA >= 5) |>
  mutate(status = "Standing dead")

# Combine and save
co_trees <- bind_rows(live, dead)
write_csv(co_trees, here("results", "co_trees.csv"))