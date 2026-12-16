library(rFIA)
library(tidyverse)
library(here)

options(timeout = 3600)
dir.create(here("data"), showWarnings = FALSE)

# Colorado forest inventory data
co <- getFIA(states = "CO", dir = here("data"))
