# =============================================================================
# Prepare GFAS monthly carbon emissions as annual 12-band GeoTIFF stacks
# =============================================================================
# Run BEFORE the GEE step 1 (00_GEE/peatland_fire_GEE_exports.js).
# Author: Johanna Schoenecker
#
# Input:  data/GFAS/CAMS_GFAS_Cem_<YYYYMM>.hdf5
#         Monthly GFAS carbon emissions (subdataset "C_emitted", kg C per 0.1°
#         cell per month), as derived for State of Wildfires (Kelley et al. 2025).
# Output: data/GFAS_annual_stacks/CAMS_GFAS_Cem_<YEAR>_stack.tif
#         One 12-band float32 GeoTIFF per year (bands C_emitted_<YYYYMM>).
#         Upload these as EE assets to <ASSET_ROOT>/GFAS_annual_monthly/
#         keeping the file name (without .tif) as the asset name.
# =============================================================================

library(here)
library(terra)
library(ncdf4)

# The HDF5 files have no georeferencing. Their first row is the northernmost
# latitude band (89.95°N) and the first column is 179.95°W. Recent terra
# versions "auto-flip" such files, so read with noflip = TRUE and verify the
# orientation against the raw array.
read_gfas_month <- function(f) {
  r <- rast(f, subds = "C_emitted", noflip = TRUE)
  ext(r) <- c(-180, 180, -90, 90)
  crs(r) <- "EPSG:4326"

  raw <- ncvar_get(nc <- nc_open(f), "C_emitted")   # dims: [lon, lat], lat index 1 = north
  nc_close(nc)
  top_row <- values(r, row = 1, nrows = 1)[, 1]
  if (!isTRUE(all.equal(as.numeric(top_row), as.numeric(raw[, 1]))))
    stop("Unexpected row order in ", basename(f), ": check raster orientation")
  r
}

in_dir  <- here("data", "GFAS")
out_dir <- here("data", "GFAS_annual_stacks")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

files <- list.files(in_dir, pattern = "^CAMS_GFAS_Cem_\\d{6}\\.hdf5$", full.names = TRUE)
yyyymm <- sub("^CAMS_GFAS_Cem_(\\d{6})\\.hdf5$", "\\1", basename(files))

for (yr in sort(unique(substr(yyyymm, 1, 4)))) {
  cat("Processing year:", yr, "\n")

  sel <- order(yyyymm)[substr(sort(yyyymm), 1, 4) == yr]
  stack <- rast(lapply(files[sel], read_gfas_month))
  names(stack) <- paste0("C_emitted_", yyyymm[sel])

  writeRaster(stack, file.path(out_dir, paste0("CAMS_GFAS_Cem_", yr, "_stack.tif")),
              overwrite = TRUE,
              wopt = list(datatype = "FLT4S", gdal = c("COMPRESS=LZW")))
}

cat("Done. Stacks written to", out_dir, "\n")
