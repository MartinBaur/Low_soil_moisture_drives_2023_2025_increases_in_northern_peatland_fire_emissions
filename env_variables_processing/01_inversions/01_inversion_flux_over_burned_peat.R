# =============================================================================
# CAMS inversion fluxes over burned-peat grid cells
# =============================================================================
# Manuscript: "Low soil moisture drives 2023-2025 increases in northern
#              peatland fire emissions"
# Used for:   Fig. S3; main-text inversion numbers (Results, para. on
#             "Inversion-based emission estimates"); Methods section
#             "Land surface carbon fluxes based on atmospheric inversions".
# Author:     Johanna Schoenecker
#
# For each PeatML cover threshold (10-50 %), this script:
#   1. Reads monthly burned-peat area on a 1° grid (exported from Google Earth
#      Engine, 00_GEE/peatland_fire_GEE_exports.js step 2: MODIS MCD64A1 x PeatML,
#      one CSV per threshold/year/lat band).
#   2. Reads monthly CAMS v25r3 posterior biosphere flux + cell area (1°).
#   3. Keeps cell-months with burned peat > 0, converts flux (kg C m-2 month-1)
#      to mass (kg C) using the cell area, and sums to annual Tg C.
#   4. Splits totals into Northern (>40°N) and Tropical (20°S-40°N), the same
#      zones as the bottom-up emissions (Methods). Cells south of 20°S are
#      labelled "Other" and excluded from the regional results.
#      (An earlier version used 23.5°N, which counted the Florida Everglades
#      as northern.)
#
# Inputs (see README for sources):
#   data/MODIS_PeatML_global1deg/burned_peat_1deg_peat<THR>_<YEAR>_lat<..>.csv
#   data/Inversions/z_cams_l_cams55_<YYYYMM>_FT25r3_ra_sfc_mm_co2_flux.nc
# Outputs (output/inversions/), one set per threshold:
#   annual_burned_peat_totals_peat<THR>.csv
#   annual_peat_flux_inversions_peat<THR>.csv
#   annual_flux_by_region_peat<THR>.csv
#   burned_cell_flux_monthly_peat<THR>.csv
#   + diagnostic PNGs
# =============================================================================

library(here)
library(tidyverse)
library(terra)

# -----------------------------------------------------------------------------
# Settings
# -----------------------------------------------------------------------------
THRESHOLDS <- c(10L, 20L, 30L, 40L, 50L)   # PeatML cover thresholds (%)

csv_dir <- here("data", "MODIS_PeatML_global1deg")
inv_dir <- here("data", "Inversions")
out_dir <- here("output", "inversions")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

flux_var  <- "flux_apos_bio"   # posterior land flux (incl. fires, excl. fossil)
prior_var <- "flux_apri_bio"   # prior land flux (used for an optional anomaly)

# Latitude limits for the regional split (as in the Methods)
NORTH_LAT <- 40    # Northern: lat > 40°N
SOUTH_LAT <- -20   # Tropical: 20°S <= lat <= 40°N


# -----------------------------------------------------------------------------
# CAMS fluxes (read once, shared by all thresholds)
# -----------------------------------------------------------------------------
nc_files <- sort(list.files(inv_dir, pattern = "\\.nc$", full.names = TRUE))

extract_cams <- function(f) {
  ym <- str_extract(basename(f), "\\d{6}")
  r  <- rast(f)
  xy <- crds(r[[flux_var]], na.rm = FALSE)
  tibble(lon        = xy[, 1],
         lat        = xy[, 2],
         year       = as.integer(substr(ym, 1, 4)),
         month      = as.integer(substr(ym, 5, 6)),
         flux_post  = values(r[[flux_var]])[, 1],
         flux_prior = values(r[[prior_var]])[, 1],
         cell_area  = values(r[["area"]])[, 1])
}

cat("Reading", length(nc_files), "CAMS files...\n")
cams <- map_dfr(nc_files, extract_cams) %>%
  mutate(lon = ifelse(lon > 180, lon - 360, lon),   # guard 0-360 convention
         lon = round(lon - 0.5) + 0.5,              # snap to common .5 grid
         lat = round(lat - 0.5) + 0.5)


# -----------------------------------------------------------------------------
# Per-threshold analysis
# -----------------------------------------------------------------------------
run_threshold <- function(thr) {

  peat_tag     <- paste0("peat", thr)
  title_suffix <- paste0("(PeatML ≥", thr, "%)")
  outfile      <- function(name, ext) file.path(out_dir, paste0(name, "_", peat_tag, ".", ext))

  # --- 1. Burned peat area from GEE exports ----------------------------------
  files <- list.files(csv_dir, pattern = paste0("burned_peat_1deg_", peat_tag, "_.*\\.csv$"),
                      full.names = TRUE)
  cat("\n[", peat_tag, "] ", length(files), " burned-peat CSV files\n", sep = "")

  year_regex <- paste0("(?<=", peat_tag, "_)\\d{4}")

  burned_long <- map_dfr(files, function(f) {
    read_csv(f, show_col_types = FALSE) %>%
      mutate(year = as.integer(str_extract(basename(f), year_regex)))
  }) %>%
    select(-any_of(c("system:index", ".geo"))) %>%
    pivot_longer(starts_with("month_"), names_to = "month", values_to = "burned_peat_m2") %>%
    mutate(month          = as.integer(str_remove(month, "month_")),
           burned_peat_m2 = replace_na(burned_peat_m2, 0),
           lon            = round(lon - 0.5) + 0.5,
           lat            = round(lat - 0.5) + 0.5)

  # Note: 2025 covers January-October only (months 11-12 are zero).
  annual_burned <- burned_long %>%
    group_by(year) %>%
    summarise(burned_peat_Mha = sum(burned_peat_m2, na.rm = TRUE) / 1e10, .groups = "drop") %>%
    arrange(year)
  write_csv(annual_burned, outfile("annual_burned_peat_totals", "csv"))

  # --- 2. Join with CAMS and convert to mass ----------------------------------
  burned_cell_flux <- burned_long %>%
    inner_join(cams, by = c("lon", "lat", "year", "month")) %>%
    filter(burned_peat_m2 > 0) %>%
    mutate(flux_post_kgC = flux_post * cell_area,                 # kg C m-2 * m2
           flux_anom_kgC = (flux_post - flux_prior) * cell_area,
           region = case_when(lat >  NORTH_LAT                     ~ "Northern",
                              lat >= SOUTH_LAT & lat <= NORTH_LAT ~ "Tropical",
                              TRUE                                   ~ "Other"))

  n_burned <- sum(burned_long$burned_peat_m2 > 0)
  cat(sprintf("[%s] burned-peat cell-months: %d, matched to CAMS: %d\n",
              peat_tag, n_burned, nrow(burned_cell_flux)))

  # --- 3. Annual totals ---------------------------------------------------------
  annual_flux <- burned_cell_flux %>%
    group_by(year) %>%
    summarise(burned_peat_Mha = sum(burned_peat_m2) / 1e10,
              flux_post_TgC   = sum(flux_post_kgC, na.rm = TRUE) / 1e9,
              flux_anom_TgC   = sum(flux_anom_kgC, na.rm = TRUE) / 1e9,
              n_cell_months   = n(),
              .groups = "drop")

  annual_by_region <- burned_cell_flux %>%
    group_by(year, region) %>%
    summarise(burned_peat_Mha = sum(burned_peat_m2) / 1e10,
              flux_post_TgC   = sum(flux_post_kgC, na.rm = TRUE) / 1e9,
              n_cell_months   = n(),
              .groups = "drop") %>%
    arrange(year, region)

  write_csv(annual_flux,      outfile("annual_peat_flux_inversions", "csv"))
  write_csv(annual_by_region, outfile("annual_flux_by_region", "csv"))
  write_csv(burned_cell_flux, outfile("burned_cell_flux_monthly", "csv"))

  # --- 4. Diagnostic plots ------------------------------------------------------
  scale_factor <- max(annual_flux$flux_post_TgC, na.rm = TRUE) /
                  max(annual_flux$burned_peat_Mha, na.rm = TRUE)

  p1 <- ggplot(annual_flux, aes(x = year)) +
    geom_col(aes(y = flux_post_TgC), fill = "steelblue", alpha = 0.85) +
    geom_hline(yintercept = 0, linewidth = 0.3, colour = "grey40") +
    geom_point(aes(y = burned_peat_Mha * scale_factor), colour = "firebrick", size = 3) +
    geom_line(aes(y = burned_peat_Mha * scale_factor), colour = "firebrick",
              linewidth = 0.4, linetype = "dashed") +
    scale_x_continuous(breaks = annual_flux$year) +
    scale_y_continuous(name     = "Posterior flux over burned peat cells (Tg C yr⁻¹)",
                       sec.axis = sec_axis(~ . / scale_factor, name = "Burned peat area (Mha)")) +
    labs(x = "Year", title = paste("Inversion flux vs burned peat area", title_suffix)) +
    theme_bw()
  ggsave(outfile("flux_vs_burnedarea", "png"), p1, width = 8.5, height = 5, dpi = 300)

  p2 <- ggplot(filter(annual_by_region, region != "Other"),
               aes(x = year, y = flux_post_TgC, fill = region)) +
    geom_col(position = "stack") +
    geom_hline(yintercept = 0, linewidth = 0.3, colour = "grey40") +
    scale_x_continuous(breaks = unique(annual_by_region$year)) +
    scale_fill_manual(values = c(Tropical = "#FF3333", Northern = "#3399FF")) +
    labs(title = paste("Posterior flux over burned peat cells by region", title_suffix),
         x = "Year", y = "Flux (Tg C yr⁻¹)", fill = NULL) +
    theme_bw()
  ggsave(outfile("annual_flux_by_region", "png"), p2, width = 9, height = 4.5, dpi = 300)

  invisible(annual_by_region)
}

walk(THRESHOLDS, run_threshold)
cat("\nDone. Outputs written to", out_dir, "\n")
