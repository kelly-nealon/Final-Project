# Final-Project

# Changes in Colorado's Forests, 2005-2023

**Author:** Kelly Nealon

This analysis looks at how live and standing dead trees have changed in Colorado's forests, and which species have declined the most. It uses USDA Forest Service Forest Inventory and Analysis (FIA) data for six different tree species.

**Main finding:** From 2013 to 2023, four of the six tree species lost live trees. Engelmann spruce lost the most and was the only one with a clear increase in standing dead trees.

## Files

- `Final-Project_Nealon.Rmd`: the report, including all charts and analysis
- `Final-Project_Nealon.html`: the finished report
- `get_data.R`: downloads the Colorado FIA data (about 165 MB)
- `make_table.R`: calculates trees per acre by species and year
- `results/co_trees.csv`: the summary table used in the report

## How to run it

1. Install the packages: `install.packages(c("tidyverse", "rmarkdown", "plotly", "here", "rFIA"))`
2. Open the project in RStudio and knit `Final-Project_Nealon.Rmd`.

The summary table is included, you don't need to download the raw data. To rebuild it from scratch, run `get_data.R` and then `make_table.R`. The raw data is not in this repo because of its size.

## Data source

USDA Forest Service, FIA DataMart, downloaded December 14, 2026.