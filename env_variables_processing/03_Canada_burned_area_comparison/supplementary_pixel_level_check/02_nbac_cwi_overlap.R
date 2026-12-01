# =============================================================================
# NBAC fire polygons x Canadian Wetland Inventory (CWI v3) wetland pixels
# =============================================================================
# Supporting check for Fig. S2 (see 01_modis_cwi_overlap.py).
# Author: Johanna Schoenecker
#
# For each NBAC fire polygon in a year, extracts all 10 m CWI pixels inside the
# polygon and keeps wetland classes 1-5 (bog, fen, swamp, marsh, shallow water).
#
# Inputs:
#   data/canadian-wetland-inventory-v3a-classification.tif
#   data/NFDB_Canada/NBAC_1972to2024_20250506.shp   (Canadian NBAC polygons)
# Output:
#   output/Canada/burned_peat_outputs/burned_peat_NBAC_<year>.csv
#   columns: ID, peat_class, cell, x, y, fire_year, fire_id, poly_i
# =============================================================================

library(here)
library(terra)
library(data.table)

YEARS   <- 2015:2024   # NBAC release used covers fires up to 2024
out_dir <- here("output", "Canada", "burned_peat_outputs")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

peat <- rast(here("data", "canadian-wetland-inventory-v3a-classification.tif"))
nbac <- vect(here("data", "NFDB_Canada", "NBAC_1972to2024_20250506.shp"))
nbac <- project(nbac, crs(peat))

for (year in YEARS) {

  nbac_year    <- nbac[nbac$YEAR == year, ]
  output_file  <- file.path(out_dir, paste0("burned_peat_NBAC_", year, ".csv"))
  if (file.exists(output_file)) { message("Exists, skipping: ", output_file); next }
  wrote_header <- FALSE

  cat("[", year, "] processing ", nrow(nbac_year), " fire polygons\n", sep = "")

  for (i in seq_len(nrow(nbac_year))) {

    if (i %% 50 == 0) cat("  polygon", i, "of", nrow(nbac_year), "\n")
    poly <- nbac_year[i, ]

    # Crop to the polygon extent first (much cheaper than extracting from the full raster)
    peat_crop <- tryCatch(crop(peat, ext(poly)), error = function(e) NULL)
    if (is.null(peat_crop)) next

    result <- tryCatch(terra::extract(peat_crop, poly, cells = TRUE, xy = TRUE),
                       error = function(e) NULL)
    if (is.null(result) || nrow(result) == 0) next

    names(result)[2] <- "peat_class"
    result <- result[result$peat_class %in% 1:5, ]
    if (nrow(result) == 0) next

    result$fire_year <- poly$YEAR
    result$fire_id   <- poly$NFIREID
    result$poly_i    <- i

    fwrite(result, file = output_file, append = wrote_header, col.names = !wrote_header)
    wrote_header <- TRUE

    rm(peat_crop, result); gc()
  }
}

cat("Done. Outputs written to", out_dir, "\n")
