# =============================================================================
# Statistics reported in the main text for the inversion comparison
# =============================================================================
# Reproduces (Results, "Inversion-based emission estimates ..."):
#   - Northern (>40°N) net flux over burned-peat cells in 2023, 2024, 2025
#     (203.8, 67.3 and 1.1 Tg C yr-1 at the 50 % threshold)
#   - Regression of northern net flux on total northern peatland burned area:
#       50 % threshold: slope 140.7 Tg C per Mha, r2 = 0.95, p < 0.001
#       20 % threshold: slope  38.4 Tg C per Mha, r2 = 0.90, p < 0.001
#   - 2015-2022 mean northern flux: -9.4 +/- 8.1 Tg C (mean +/- 1 SD, n = 8)
# Author:     Johanna Schoenecker
#
# NOTE: the regression uses the bottom-up MODIS burned area on northern
# peatlands from Tables S1 (50 %) and S4 (20 %) as the predictor, which is
# stored in data/northern_peat_burned_area_TablesS1_S4.csv. That burned area
# comes from the lead author's bottom-up pipeline, not from this code.
#
# Inputs: output/inversions/annual_flux_by_region_peat{50,20}.csv
#         data/northern_peat_burned_area_TablesS1_S4.csv
# Output: output/inversions/inversion_statistics.txt
# =============================================================================

library(here)
library(tidyverse)

out_dir <- here("output", "inversions")
ba      <- read_csv(here("data", "northern_peat_burned_area_TablesS1_S4.csv"),
                    show_col_types = FALSE)

sink(file.path(out_dir, "inversion_statistics.txt"), split = TRUE)

for (thr in c(50, 20)) {

  northern <- read_csv(file.path(out_dir, paste0("annual_flux_by_region_peat", thr, ".csv")),
                       show_col_types = FALSE) %>%
    filter(region == "Northern") %>%
    left_join(ba %>% filter(threshold == thr) %>% select(year, northern_BA_Mha),
              by = "year")

  cat("\n=========== PeatML threshold", thr, "% ===========\n")
  cat("Northern net flux over burned-peat cells (Tg C yr-1):\n")
  print(northern %>% select(year, flux_post_TgC) %>% mutate(flux_post_TgC = round(flux_post_TgC, 1)),
        n = Inf)

  pre <- northern %>% filter(year <= 2022) %>% pull(flux_post_TgC)
  cat(sprintf("\n2015-2022 mean +/- SD: %.1f +/- %.1f Tg C (n = %d)\n",
              mean(pre), sd(pre), length(pre)))

  fit <- lm(flux_post_TgC ~ northern_BA_Mha, data = northern)
  s   <- summary(fit)
  cat(sprintf("Flux ~ northern burned area (Tables S1/S4): slope = %.1f Tg C per Mha, r2 = %.2f, p = %.2g\n",
              coef(fit)[2], s$r.squared, coef(s)[2, 4]))
}

sink()
