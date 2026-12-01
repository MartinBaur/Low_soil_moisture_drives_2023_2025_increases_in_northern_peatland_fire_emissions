# =============================================================================
# Fig. S2: burned peat area in Canada across peat maps and burned-area products
# =============================================================================
# Used for:   Fig. S2; Methods section "Sensitivity to spatial resolution of
#             fire and peat maps".
# Author:     Johanna Schoenecker
#
# Crossed comparison of two burned-area products (MODIS MCD64A1, 500 m;
# NBAC, 30 m) with three peat/wetland maps (Canadian Wetland Inventory v3,
# PEATMAP, and Peat-ML at >=10/20/30/40/50 % cover) within Canada.
#
# Inputs (annual overlap areas in km2, exported from Google Earth Engine;
# 00_GEE/peatland_fire_GEE_exports.js, step 3):
#   data/Canada_MODIS_NBAC_peat_overlap_summary_3way_2001_2024.csv
#       (CWI, PEATMAP and PeatML>=50 % overlaps)
#   data/Canada_MODIS_NBAC_peat_overlap_summary_3way_2001_2024_CanadaMask_PeatML<THR>.csv
#       (PeatML>=10/20/30/40 % overlaps)
# Output (output/Canada/):
#   peat_burned_area_overlap.svg / .png          (Fig. S2)
#   peat_burned_area_overlap_diff_vs_CWI.png     (difference relative to CWI)
#   Canada_burned_peat_area_long.csv
# =============================================================================

library(here)
library(data.table)
library(tidyverse)
library(ggdist)      # theme_ggdist() (same theme as tidybayes::theme_tidybayes())

data_dir <- here("data")
out_dir  <- here("output", "Canada")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

# --- Read and merge overlap tables ----------------------------------------------------
df <- fread(file.path(data_dir, "Canada_MODIS_NBAC_peat_overlap_summary_3way_2001_2024.csv"))

for (thr in c(10, 20, 30, 40)) {
  new_df   <- fread(file.path(data_dir, paste0(
    "Canada_MODIS_NBAC_peat_overlap_summary_3way_2001_2024_CanadaMask_PeatML", thr, ".csv")))
  new_cols <- setdiff(names(new_df), names(df))
  df       <- merge(df, new_df[, c("year", new_cols), with = FALSE], by = "year", all.x = TRUE)
}

peat_levels <- c("CWI", "PEATMAP", paste0("PeatML ≥", c(10, 20, 30, 40, 50), "%"))

df_long <- df %>%
  select(year, matches("^overlap_(cwi|peatmap|peatml\\d+)_(modis|nbac)_km2$")) %>%
  mutate(across(-year, as.numeric)) %>%
  pivot_longer(-year, names_to = "series", values_to = "area_km2") %>%
  mutate(
    peat_map = case_when(
      str_detect(series, "cwi")     ~ "CWI",
      str_detect(series, "peatmap") ~ "PEATMAP",
      TRUE ~ paste0("PeatML ≥", str_extract(series, "(?<=peatml)\\d+"), "%")),
    peat_map     = factor(peat_map, levels = peat_levels),
    burn_product = if_else(str_detect(series, "modis"), "MODIS MCD64A1", "NBAC")
  )

write_csv(df_long, file.path(out_dir, "Canada_burned_peat_area_long.csv"))

# --- Fig. S2 --------------------------------------------------------------------------
p <- ggplot(df_long, aes(x = year, y = area_km2, color = peat_map, linetype = burn_product)) +
  geom_line(linewidth = 0.5) +
  geom_point(size = 1) +
  scale_color_manual(values = c(
    "CWI"           = "cyan4",
    "PEATMAP"       = "magenta4",
    "PeatML ≥10%" = "#FEC44F",
    "PeatML ≥20%" = "#D95F0E",
    "PeatML ≥30%" = "#993404",
    "PeatML ≥40%" = "#662200",
    "PeatML ≥50%" = "#331100")) +
  labs(x = "Year",
       y = expression("Burned peat/ wetland area (km"^2*")"),
       color = "Peat map", linetype = "Burned area product") +
  theme_ggdist(base_size = 13)

ggsave(file.path(out_dir, "peat_burned_area_overlap.svg"), p, width = 210, height = 150, units = "mm")
ggsave(file.path(out_dir, "peat_burned_area_overlap.png"), p, width = 210, height = 150, units = "mm", dpi = 300)

# --- Difference from CWI (supporting) ---------------------------------------------------
df_diff <- df_long %>%
  filter(peat_map != "CWI") %>%
  left_join(df_long %>% filter(peat_map == "CWI") %>% select(year, burn_product, cwi_area = area_km2),
            by = c("year", "burn_product")) %>%
  mutate(diff_vs_cwi = area_km2 - cwi_area,
         direction   = if_else(diff_vs_cwi >= 0, "Overestimate", "Underestimate"))

p_diff <- ggplot(df_diff, aes(x = year, y = diff_vs_cwi, fill = direction)) +
  geom_col(width = 0.8) +
  geom_hline(yintercept = 0, linewidth = 0.4, colour = "grey30") +
  facet_grid(peat_map ~ burn_product) +
  scale_fill_manual(values = c(Overestimate = "red", Underestimate = "blue")) +
  labs(x = "Year", y = expression("Difference in burned peat/wetland area vs CWI (km"^2*")"), fill = NULL) +
  theme_minimal(base_size = 12) +
  theme(strip.text.y = element_text(angle = 0, hjust = 0),
        axis.text.x  = element_text(angle = 45, hjust = 1),
        legend.position = "bottom")

ggsave(file.path(out_dir, "peat_burned_area_overlap_diff_vs_CWI.png"), p_diff,
       width = 210, height = 250, units = "mm", dpi = 300)

cat("Done. Outputs written to", out_dir, "\n")
