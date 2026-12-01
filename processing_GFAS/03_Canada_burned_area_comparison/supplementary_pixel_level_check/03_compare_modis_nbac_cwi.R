# =============================================================================
# MODIS vs NBAC burned area on CWI wetland classes (pixel-level check)
# =============================================================================
# Supporting check for Fig. S2 and the statement that MODIS-based peat burned
# area agrees with finer-scale (30 m) NBAC burned area in Canada.
# Author: Johanna Schoenecker
#
# Inputs (from 01_modis_cwi_overlap.py and 02_nbac_cwi_overlap.R):
#   output/Canada/burned_peat_outputs/burned_peat_pixels_<year>.csv
#   output/Canada/burned_peat_outputs/burned_peat_NBAC_<year>.csv
# Area: each CWI pixel is 10 m x 10 m = 0.01 ha.
# Output (output/Canada/):
#   MODIS_NBAC_ratio_by_threshold.png / .csv
#   MODIS_vs_NBAC_by_class_threshold.png
# =============================================================================

library(here)
library(data.table)
library(tidyverse)

YEARS      <- 2015:2024
THRESHOLDS <- c(0, 0.1, 0.25, 0.5, 0.75, 0.9, 1)   # minimum wetland fraction of MODIS pixel
PIXEL_HA   <- 0.01

in_dir  <- here("output", "Canada", "burned_peat_outputs")
out_dir <- here("output", "Canada")

class_labels <- c("1" = "Bog", "2" = "Fen", "3" = "Swamp", "4" = "Marsh", "5" = "Water")
label_class  <- function(x) factor(recode(as.character(x), !!!class_labels), levels = class_labels)

# --- MODIS burned wetland area by year, class and wetland-fraction threshold --------
modis <- map_dfr(YEARS, function(yr) {
  df <- fread(file.path(in_dir, paste0("burned_peat_pixels_", yr, ".csv")),
              select = c("peat_class", "peat_fraction"))
  map_dfr(THRESHOLDS, function(thr) {
    df[peat_fraction > thr, .N, by = peat_class][, `:=`(year = yr, threshold = thr)]
  })
}) %>%
  mutate(area_ha = N * PIXEL_HA, peat_class_label = label_class(peat_class))

# --- NBAC burned wetland area by year and class --------------------------------------
nbac <- map_dfr(YEARS, function(yr) {
  fread(file.path(in_dir, paste0("burned_peat_NBAC_", yr, ".csv")), select = "peat_class")[
    , .N, by = peat_class][, year := yr]
}) %>%
  mutate(area_ha = N * PIXEL_HA, peat_class_label = label_class(peat_class))

# --- Ratio of total MODIS to NBAC burned wetland area ---------------------------------
ratio_df <- modis %>%
  group_by(year, threshold) %>% summarise(area_modis = sum(area_ha), .groups = "drop") %>%
  left_join(nbac %>% group_by(year) %>% summarise(area_nbac = sum(area_ha)), by = "year") %>%
  mutate(ratio = area_modis / area_nbac)
write_csv(ratio_df, file.path(out_dir, "MODIS_NBAC_ratio_by_threshold.csv"))

p_ratio <- ggplot(ratio_df, aes(x = threshold, y = ratio, colour = factor(year))) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2) +
  geom_hline(yintercept = 1, linetype = "dashed", colour = "grey40", linewidth = 0.6) +
  scale_colour_manual(values = c(
    "2015" = "#264653", "2016" = "#2A9D8F", "2017" = "#57CC99", "2018" = "#E9C46A",
    "2019" = "#F4A261", "2020" = "#E76F51", "2021" = "#E63946", "2022" = "#9B2335",
    "2023" = "#6A0572", "2024" = "#3A0CA3")) +
  scale_x_continuous(breaks = THRESHOLDS, labels = as.character(THRESHOLDS)) +
  labs(x = "Wetland fraction threshold (MODIS pixel)", y = "MODIS / NBAC burned area ratio",
       colour = "Year", title = "Agreement between MODIS and NBAC burned wetland area (CWI)") +
  theme_bw(base_size = 13) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank())
ggsave(file.path(out_dir, "MODIS_NBAC_ratio_by_threshold.png"), p_ratio, width = 9, height = 6, dpi = 300)

# --- Per-class scatter (non-water classes) with zero-intercept slope -----------------
compare_by_class <- modis %>%
  filter(peat_class_label != "Water") %>%
  group_by(year, threshold, peat_class_label) %>% summarise(modis_area_ha = sum(area_ha), .groups = "drop") %>%
  left_join(nbac %>% filter(peat_class_label != "Water") %>%
              group_by(year, peat_class_label) %>% summarise(nbac_area_ha = sum(area_ha), .groups = "drop"),
            by = c("year", "peat_class_label"))

stats_labels <- compare_by_class %>%
  group_by(peat_class_label, threshold) %>%
  summarise(slope = coef(lm(modis_area_ha ~ 0 + nbac_area_ha))[1], .groups = "drop") %>%
  mutate(label = sprintf("Slope = %.2f", slope))

axis_max <- max(compare_by_class$nbac_area_ha, compare_by_class$modis_area_ha, na.rm = TRUE)

p_class <- ggplot(compare_by_class, aes(x = nbac_area_ha, y = modis_area_ha)) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", colour = "grey40") +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "black", linewidth = 0.5) +
  geom_point(aes(colour = peat_class_label), size = 2.5, alpha = 0.9) +
  geom_text(data = stats_labels, aes(x = 0.05 * axis_max, y = 0.92 * axis_max, label = label),
            inherit.aes = FALSE, hjust = 0, size = 3) +
  facet_grid(peat_class_label ~ threshold) +
  coord_equal(xlim = c(0, axis_max), ylim = c(0, axis_max), expand = FALSE) +
  scale_colour_manual(values = c(Bog = "#C38E00", Fen = "#9ACC00", Swamp = "#F79400", Marsh = "#E6E600")) +
  labs(x = "NBAC burned area (ha)", y = "MODIS burned area (ha)",
       title = "MODIS vs NBAC burned area by CWI class and wetland-fraction threshold",
       subtitle = "Non-water classes; dashed line 1:1, solid line linear fit") +
  theme_classic() +
  theme(legend.position = "none", strip.background = element_rect(fill = "grey95", colour = "grey70"))
ggsave(file.path(out_dir, "MODIS_vs_NBAC_by_class_threshold.png"), p_class, width = 14, height = 9, dpi = 300)

cat("Done. Outputs written to", out_dir, "\n")
