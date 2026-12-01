# =============================================================================
# GFAS fire emissions over PeatML peatland cells: annual northern vs tropical
# =============================================================================
# Used for:   GFAS series in Fig. 1c and Fig. S4c; GFAS columns of
#             Tables S2 (50 %) and S5 (20 %); Methods section "Emissions from
#             the Global Fire Assimilation System".
# Author:     Johanna Schoenecker
#
# Input: data/GFAS_PeatML<THR>_northern_tropical_monthly_2003_2025.csv
#        Monthly GFAS carbon emissions (kg C) summed over all 0.1° GFAS cells
#        that overlap PeatML at >= THR % cover, split into northern and
#        tropical regions. These tables are exported from Google Earth Engine
#        (00_GEE/peatland_fire_GEE_exports.js, step 1).
#        Columns: year, month, north_kgC, tropical_kgC
# Output (output/GFAS/):
#   GFAS_peat_emissions_annual_all_thresholds.csv  (Tg C, by year x threshold)
#   GFAS_emissions_peat_PeatML50_2015_2025.svg/.png
#   GFAS_emissions_peat_PeatML20_2015_2025.svg/.png
#   GFAS_northern_share_by_threshold.png
# =============================================================================

library(here)
library(data.table)
library(tidyverse)
library(scales)

data_dir   <- here("data")
out_dir    <- here("output", "GFAS")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

thresholds <- c(10, 20, 30, 40, 50)
YEAR_MIN   <- 2015   # manuscript study period: Apr 2015 - Oct 2025

# --- Read all thresholds -----------------------------------------------------------
gfas_monthly <- rbindlist(lapply(thresholds, function(thr) {
  f <- file.path(data_dir, paste0("GFAS_PeatML", thr, "_northern_tropical_monthly_2003_2025.csv"))
  if (!file.exists(f)) { message("File not found: ", f); return(NULL) }
  fread(f)[, threshold := thr]
}))

# --- Annual totals (kg C -> Tg C) --------------------------------------------------
gfas_annual <- gfas_monthly %>%
  group_by(threshold, year) %>%
  summarise(Northern_TgC = sum(north_kgC,    na.rm = TRUE) / 1e9,
            Tropical_TgC = sum(tropical_kgC, na.rm = TRUE) / 1e9,
            .groups = "drop") %>%
  mutate(northern_share = Northern_TgC / (Northern_TgC + Tropical_TgC))

write_csv(gfas_annual, file.path(out_dir, "GFAS_peat_emissions_annual_all_thresholds.csv"))

# Print the values reported in Tables S2 / S5
gfas_annual %>%
  filter(threshold %in% c(50, 20), year >= YEAR_MIN) %>%
  mutate(across(ends_with("TgC"), ~ round(.x, 4))) %>%
  select(threshold, year, Northern_TgC, Tropical_TgC) %>%
  print(n = Inf)

# --- Stacked bar chart per threshold -------------------------------------------------
plot_stacked <- function(thr) {
  d <- gfas_annual %>%
    filter(threshold == thr, year >= YEAR_MIN) %>%
    pivot_longer(c(Northern_TgC, Tropical_TgC), names_to = "region", values_to = "emissions_TgC") %>%
    mutate(region = factor(str_remove(region, "_TgC"), levels = c("Tropical", "Northern")))

  p <- ggplot(d, aes(x = year, y = emissions_TgC, fill = region)) +
    geom_col(width = 0.8) +
    scale_fill_manual(values = c(Northern = "#3399FF", Tropical = "#FF3333")) +
    scale_x_continuous(breaks = YEAR_MIN:2025) +
    labs(x = "Year", y = "Peat fire emissions (Tg C)", fill = "Region",
         subtitle = paste0("GFAS, PeatML ≥", thr, "%")) +
    theme_bw(base_size = 13) +
    theme(legend.position = "top")

  stem <- file.path(out_dir, paste0("GFAS_emissions_peat_PeatML", thr, "_2015_2025"))
  ggsave(paste0(stem, ".svg"), p, width = 210, height = 150, units = "mm")
  ggsave(paste0(stem, ".png"), p, width = 210, height = 150, units = "mm", dpi = 300)
}
walk(c(50, 20), plot_stacked)

# --- Northern share of peat emissions across thresholds ------------------------------
p_share <- gfas_annual %>%
  filter(year >= YEAR_MIN) %>%
  mutate(threshold = factor(paste0("PeatML ≥", threshold, "%"),
                            levels = paste0("PeatML ≥", thresholds, "%"))) %>%
  ggplot(aes(x = year, y = northern_share, colour = threshold, group = threshold)) +
  geom_line(linewidth = 0.9) +
  geom_point(size = 2.5) +
  scale_y_continuous(labels = percent_format(accuracy = 1), limits = c(0, 1),
                     name = "Northern share of GFAS peat emissions") +
  scale_x_continuous(breaks = YEAR_MIN:2025) +
  scale_colour_manual(values = c("#F5E6C8", "#C8954A", "#8B5E2A", "#5C3311", "#2C1505"),
                      name = "Peat threshold") +
  labs(x = "Year") +
  theme_minimal(base_size = 13) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1), legend.position = "top",
        panel.grid.minor = element_blank())

ggsave(file.path(out_dir, "GFAS_northern_share_by_threshold.png"), p_share,
       width = 210, height = 150, units = "mm", dpi = 300)

cat("Done. Outputs written to", out_dir, "\n")
