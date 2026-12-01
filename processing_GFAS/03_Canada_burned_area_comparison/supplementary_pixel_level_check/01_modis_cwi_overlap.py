"""
MODIS MCD64A1 burned pixels x Canadian Wetland Inventory (CWI v3) wetland pixels.

Supporting check for Fig. S2 / Methods "Sensitivity to spatial resolution of
fire and peat maps": pixel-level agreement between MODIS (500 m) and NBAC
(30 m) burned area on CWI wetland classes in Canada.
Author: Johanna Schoenecker

For every burned 500 m MODIS pixel, the 10 m CWI pixels it covers are read.
Every CWI wetland pixel (classes 1-5: bog, fen, swamp, marsh, shallow water)
under a burned MODIS pixel is written out, along with the wetland fraction of
that MODIS pixel so that a wetland-cover threshold can be applied later in R
(02_compare_modis_nbac_cwi.R).

Inputs
  --cwi     canadian-wetland-inventory-v3a-classification.tif (10 m)
  --ba-dir  folder with Canada_MCD64A1_lastBurn_YYYYMM_<year>.tif
            (annual MODIS MCD64A1 burn-date rasters clipped to Canada,
             in the CWI CRS; 00_GEE/peatland_fire_GEE_exports.js, step 4)
Output
  <out-dir>/burned_peat_pixels_<year>.csv
  columns: year, x, y, cell_row, cell_col, peat_class, burned_value,
           modis_row, modis_col, peat_fraction

Usage
  python 01_modis_cwi_overlap.py --cwi data/canadian-wetland-inventory-v3a-classification.tif \
      --ba-dir data/Canada_BA_MODIS_clipped_ALL --out-dir output/Canada/burned_peat_outputs
"""

import argparse
import os
from datetime import datetime

import numpy as np
import pandas as pd
import rasterio
from rasterio.windows import from_bounds
from tqdm import tqdm

CWI_WETLAND_CLASSES = [1, 2, 3, 4, 5]
CHUNK_SIZE = 50_000  # rows held in memory before flushing to CSV


def flush(records, outfile, wrote_header):
    if not records:
        return wrote_header
    pd.DataFrame(records).to_csv(outfile, mode="a", index=False, header=not wrote_header)
    return True


def process_year(year, cwi_path, ba_dir, out_dir):
    ba_path = os.path.join(ba_dir, f"Canada_MCD64A1_lastBurn_YYYYMM_{year}.tif")
    out_csv = os.path.join(out_dir, f"burned_peat_pixels_{year}.csv")

    if not os.path.exists(ba_path):
        print(f"[{year}] BA file not found, skipping: {ba_path}")
        return
    if os.path.exists(out_csv):  # allows resuming after interruption
        print(f"[{year}] output exists, skipping: {out_csv}")
        return

    start = datetime.now()
    records, wrote_header, n_written, n_with_peat = [], False, 0, 0

    with rasterio.open(cwi_path) as peat_src, rasterio.open(ba_path) as ba_src:
        ba = ba_src.read(1)
        rows, cols = np.where((ba != ba_src.nodata) & (ba > 0))
        print(f"[{year}] {len(rows):,} burned MODIS pixels")

        for r, c in tqdm(zip(rows, cols), total=len(rows), desc=str(year), unit="px"):
            left, top = ba_src.xy(r, c, offset="ul")
            right, bottom = ba_src.xy(r, c, offset="lr")

            window = from_bounds(left, bottom, right, top, peat_src.transform)
            window = window.round_offsets().round_lengths()
            peat = peat_src.read(1, window=window)
            if peat.size == 0:
                continue

            mask = np.isin(peat, CWI_WETLAND_CLASSES)
            if not mask.any():
                continue

            n_with_peat += 1
            peat_fraction = round(float(mask.sum() / peat.size), 3)
            wr, wc = np.where(mask)
            g_rows = wr + int(window.row_off)
            g_cols = wc + int(window.col_off)
            xs, ys = rasterio.transform.xy(peat_src.transform, g_rows, g_cols)

            for x, y, pr, pc, pclass in zip(xs, ys, g_rows, g_cols, peat[wr, wc]):
                records.append({
                    "year": year, "x": x, "y": y,
                    "cell_row": int(pr), "cell_col": int(pc),
                    "peat_class": int(pclass),
                    "burned_value": int(ba[r, c]),
                    "modis_row": int(r), "modis_col": int(c),
                    "peat_fraction": peat_fraction,
                })

            if len(records) >= CHUNK_SIZE:
                wrote_header = flush(records, out_csv, wrote_header)
                n_written += len(records)
                records = []

    wrote_header = flush(records, out_csv, wrote_header)
    n_written += len(records)
    print(f"[{year}] MODIS pixels with wetland: {n_with_peat:,}; "
          f"CWI pixels written: {n_written:,}; time: {datetime.now() - start}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cwi", required=True)
    ap.add_argument("--ba-dir", required=True)
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--years", nargs="+", type=int, default=list(range(2015, 2026)))
    args = ap.parse_args()

    os.makedirs(args.out_dir, exist_ok=True)
    for year in args.years:
        process_year(year, args.cwi, args.ba_dir, args.out_dir)


if __name__ == "__main__":
    main()
