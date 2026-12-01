/* ============================================================================
 * Google Earth Engine exports for the peatland-fire analyses
 * ============================================================================
 * Manuscript: "Low soil moisture drives 2023-2025 increases in northern
 *              peatland fire emissions"
 * Author:     Johanna Schoenecker
 *
 * Paste into the GEE Code Editor. Switch on the steps you want in RUN below,
 * press Run, then start the export tasks in the Tasks tab.
 *
 *   Step 0  PeatML threshold masks (>=10..50 %)          -> EE assets
 *   Step 1  GFAS emissions over PeatML cells, N vs Trop  -> GFAS_PeatML<T>_northern_tropical_monthly_2003_2025.csv
 *           (Fig. 1c, Fig. S4c, Tables S2/S5 GFAS columns; R: 02_GFAS/)
 *   Step 2  Monthly MODIS burned-peat area on a 1° grid  -> burned_peat_1deg_peat<T>_<YEAR>_lat<A>to<B>.csv
 *           (inversion analysis, Fig. S3; R: 01_inversions/)
 *   Step 3  Canada: MODIS/NBAC x CWI/PEATMAP/PeatML      -> Canada_MODIS_NBAC_peat_overlap_summary_3way_2001_2024_CanadaMask_PeatML<T>.csv
 *           (Fig. S2; R: 03_Canada_burned_area_comparison/)
 *   Step 4  Canada: annual last-burn month (YYYYMM)      -> Canada_MCD64A1_lastBurn_YYYYMM_<YEAR>.tif
 *           (supplementary pixel-level check; Python: 03_.../supplementary_pixel_level_check/)
 *
 * Inputs that must exist as EE assets under ASSET_ROOT (uploaded by the user):
 *   PeatML_global                       Peat-ML peatland cover (%) (Melton et al. 2022)
 *   GFAS_annual_monthly/CAMS_GFAS_Cem_<YEAR>_stack
 *                                       12-band annual GFAS C_emitted stacks (kg C per
 *                                       0.1° cell per month), built by
 *                                       02_GFAS/00_prepare_GFAS_annual_stacks.R
 *   canadian-wetland-inventory-v3a-classification   CWI v3 (10 m)
 *   PEATMAP_Canada                      PEATMAP polygons for Canada (Xu et al. 2018)
 *   NBAC_1972to2024_20250506            NBAC fire polygons (field YEAR)
 * Public datasets: MODIS/061/MCD64A1, USDOS/LSIB_SIMPLE/2017
 * ========================================================================== */


// ============================================================================
// CONFIGURATION
// ============================================================================

// Change this to your own asset folder when re-running.
var ASSET_ROOT = 'projects/ee-schoeneckerjohanna/assets/peatfires';

var RUN = {
  step0_peatmlThresholds: false,
  step1_gfasPeat:         false,
  step2_burnedPeat1deg:   false,
  step3_canadaOverlap:    false,
  step4_canadaLastBurn:   false
};

var THRESHOLDS  = [10, 20, 30, 40, 50];   // PeatML cover thresholds (%)
var DRIVE_FOLDER = 'GEE_exports';

// Step 1: regional split, as in the Methods: northern = >= GFAS_LAT_SPLIT,
// tropical = GFAS_LAT_SOUTH to GFAS_LAT_SPLIT.
// (The first export used northern >= 30°N and tropical = everything < 30°N;
// no PeatML cell with GFAS emissions lies between 30 and 40°N, so northern
// totals are unchanged.)
var GFAS_LAT_SPLIT = 40;
var GFAS_LAT_SOUTH = -20;
var GFAS_YEARS     = range(2003, 2025);

// Step 2
var BURNED_1DEG_YEARS = range(2015, 2025);  // one set of CSVs per year
var LAST_MONTH_2025   = 10;                 // study period ends Oct 2025

// Step 3
var CANADA_YEARS = range(2001, 2024);       // NBAC release used ends in 2024
// true  = count only CWI wetland classes 1-5 (bog, fen, swamp, marsh, shallow water),
//         consistent with the pixel-level Python check.
// false = count every mapped CWI pixel (behaviour of the earlier script, which made
//         CWI overlap almost equal to total burned area).
var CWI_WETLAND_CLASSES_ONLY = true;

// Step 4
var LASTBURN_YEARS = range(2015, 2025);


// ============================================================================
// SHARED HELPERS
// ============================================================================

function range(a, b) {               // inclusive integer range (client side)
  var out = [];
  for (var i = a; i <= b; i++) out.push(i);
  return out;
}

// The >=50 % mask was re-exported as "_v2"; downstream steps used that version.
function peatmlAssetId(t) {
  return ASSET_ROOT + '/PeatML_threshold_' + t + (t === 50 ? '_native_v2' : '_native');
}

function peatmlMask(t) {             // 0/1 image, 1 = PeatML cover >= t %
  return ee.Image(peatmlAssetId(t)).select(0).toByte();
}

var mcd64 = ee.ImageCollection('MODIS/061/MCD64A1').select('BurnDate');

var CANADA_BBOX = ee.Geometry.Rectangle([-141, 41.5, -52, 83], null, false);

function areaKm2(maskImage, region, scale) {
  var area = ee.Image.pixelArea()
    .updateMask(maskImage)
    .reduceRegion({
      reducer: ee.Reducer.sum(),
      geometry: region,
      scale: scale,
      maxPixels: 1e13,
      tileScale: 4
    })
    .get('area');
  return ee.Number(ee.Algorithms.If(area, area, 0)).divide(1e6);
}


// ============================================================================
// STEP 0 - PeatML threshold masks (run once)
// ============================================================================
// Binary masks (1 = Peat-ML cover >= t %, 0 otherwise) on the native 5-arcmin
// Peat-ML grid.

function step0_peatmlThresholds() {
  var peatml = ee.Image(ASSET_ROOT + '/PeatML_global').select(0);
  var proj   = peatml.projection().getInfo();
  var region = ee.Geometry.Rectangle([-180, -60.16667, 180, 89.99999], null, false);

  THRESHOLDS.forEach(function(t) {
    var name = peatmlAssetId(t).split('/').pop();
    Export.image.toAsset({
      image: peatml.gte(t).toByte().rename('peat_ge_' + t),
      description: name,
      assetId: peatmlAssetId(t),
      region: region,
      crs: proj.crs,
      crsTransform: proj.transform,
      maxPixels: 1e13,
      pyramidingPolicy: {'.default': 'sample'}
    });
  });
}


// ============================================================================
// STEP 1 - GFAS emissions over PeatML cells, northern vs tropical, monthly
// ============================================================================
// Sums GFAS carbon emissions (kg C per cell per month) over all GFAS 0.1° cells
// that fall on PeatML >= t %, separately for the northern (>= GFAS_LAT_SPLIT)
// and tropical (GFAS_LAT_SOUTH to GFAS_LAT_SPLIT) zones.
// Output columns: year, month, north_kgC, tropical_kgC

var GFAS_SCALE_M = 11132;   // ~0.1° at the equator

function gfasStack(year) {
  return ee.Image(ASSET_ROOT + '/GFAS_annual_monthly/CAMS_GFAS_Cem_' + year + '_stack');
}

function step1_gfasPeat(t) {
  var peatMask  = peatmlMask(t).gt(0);
  var lat       = ee.Image.pixelLonLat().select('latitude');
  var northMask = lat.gte(GFAS_LAT_SPLIT);
  var tropMask  = lat.lt(GFAS_LAT_SPLIT).and(lat.gte(GFAS_LAT_SOUTH));
  var northGeom = ee.Geometry.Rectangle([-180, GFAS_LAT_SPLIT, 180, 90], null, false);
  var tropGeom  = ee.Geometry.Rectangle([-180, GFAS_LAT_SOUTH, 180, GFAS_LAT_SPLIT], null, false);

  function sumOver(img, geom) {
    return img.reduceRegion({
      reducer:    ee.Reducer.sum(),
      geometry:   geom,
      crs:        'EPSG:4326',
      scale:      GFAS_SCALE_M,
      maxPixels:  1e13,
      bestEffort: true,
      tileScale:  4
    }).get('emissions');
  }

  var features = [];
  GFAS_YEARS.forEach(function(year) {
    var gfas = gfasStack(year);
    for (var m = 0; m < 12; m++) {
      var band = gfas.select([m]).rename('emissions').updateMask(peatMask);
      features.push(ee.Feature(null, {
        year:         year,
        month:        m + 1,
        north_kgC:    sumOver(band.updateMask(northMask), northGeom),
        tropical_kgC: sumOver(band.updateMask(tropMask),  tropGeom)
      }));
    }
  });

  var name = 'GFAS_PeatML' + t + '_northern_tropical_monthly_' +
             GFAS_YEARS[0] + '_' + GFAS_YEARS[GFAS_YEARS.length - 1];
  Export.table.toDrive({
    collection:  ee.FeatureCollection(features),
    description: name,
    folder:      DRIVE_FOLDER,
    fileNamePrefix: name,
    fileFormat:  'CSV',
    selectors:   ['year', 'month', 'north_kgC', 'tropical_kgC']
  });
}


// ============================================================================
// STEP 2 - Monthly MODIS burned-peat area on a 1° grid
// ============================================================================
// For each 1° cell: sum of true pixel area (m2) of MODIS MCD64A1 burned pixels
// on PeatML >= t %, per month. Split into 15° latitude bands (one export each)
// to avoid memory limits.
// Output columns: lon, lat (cell centre), month_01 ... month_12 (m2)

var LON_MIN = -180, LON_MAX = 180;
var LAT_MIN = -60,  LAT_MAX = 85, LAT_BAND = 15;
var MODIS_SCALE = 500;

function makeGrid(latLo, latHi) {
  var lons = ee.List.sequence(LON_MIN, LON_MAX - 1, 1);
  var lats = ee.List.sequence(latLo, latHi - 1, 1);
  return ee.FeatureCollection(
    lons.map(function(lon) {
      lon = ee.Number(lon);
      return lats.map(function(lat) {
        lat = ee.Number(lat);
        var cell = ee.Geometry.Rectangle([lon, lat, lon.add(1), lat.add(1)], null, false);
        return ee.Feature(cell, {lon: lon.add(0.5), lat: lat.add(0.5)});
      });
    }).flatten()
  );
}

function burnedPeatAreaImg(peat, year, month, bandRegion) {
  var peatMask = peat.gt(0).clip(bandRegion);
  var modis = mcd64
    .filter(ee.Filter.calendarRange(year, year, 'year'))
    .filter(ee.Filter.calendarRange(month, month, 'month'))
    .first();
  return modis.gt(0).updateMask(peatMask).multiply(ee.Image.pixelArea()).rename('area');
}

function addMonth(fc, peat, year, month, lastMonth, bandRegion) {
  var propName = 'month_' + (month < 10 ? '0' + month : '' + month);
  if (month > lastMonth) {
    return fc.map(function(f) { return f.set(propName, 0); });
  }
  var summed = burnedPeatAreaImg(peat, year, month, bandRegion).reduceRegions({
    collection: fc,
    reducer:    ee.Reducer.sum(),
    scale:      MODIS_SCALE
  });
  return summed.map(function(f) {
    var v = ee.Algorithms.If(f.get('sum'), f.get('sum'), 0);
    return f.set(propName, v).set('sum', null);
  });
}

function step2_burnedPeat1deg(t, year) {
  var peat      = ee.Image(peatmlAssetId(t));
  var lastMonth = (year === 2025) ? LAST_MONTH_2025 : 12;
  var prefix    = 'burned_peat_1deg_peat' + t + '_';

  for (var latLo = LAT_MIN; latLo < LAT_MAX; latLo += LAT_BAND) {
    var latHi      = Math.min(latLo + LAT_BAND, LAT_MAX);
    var bandRegion = ee.Geometry.Rectangle([LON_MIN, latLo, LON_MAX, latHi], null, false);

    var fc = makeGrid(latLo, latHi);
    for (var m = 1; m <= 12; m++) {
      fc = addMonth(fc, peat, year, m, lastMonth, bandRegion);
    }

    var name = prefix + year + '_lat' + latLo + 'to' + latHi;
    Export.table.toDrive({
      collection:     fc,
      description:    name,
      folder:         DRIVE_FOLDER,
      fileNamePrefix: name,
      fileFormat:     'CSV',
      selectors:      ['lon', 'lat',
                       'month_01', 'month_02', 'month_03', 'month_04',
                       'month_05', 'month_06', 'month_07', 'month_08',
                       'month_09', 'month_10', 'month_11', 'month_12']
    });
  }
}


// ============================================================================
// STEP 3 - Canada: annual burned area on peat/wetland maps (MODIS vs NBAC)
// ============================================================================
// Annual area (km2) where MODIS MCD64A1 or NBAC burned area overlaps CWI,
// PEATMAP and PeatML >= t %, all on the MODIS 500 m grid, masked to Canada
// (LSIB boundary). One CSV per PeatML threshold; the CWI and PEATMAP columns
// are identical across the files.

var canada     = ee.FeatureCollection('USDOS/LSIB_SIMPLE/2017')
                   .filter(ee.Filter.eq('country_na', 'Canada'));
var canadaMask = ee.Image().byte().paint(canada, 1).selfMask();

function step3_canadaOverlap(t) {
  var peatml    = peatmlMask(t);
  var cwi       = ee.Image(ASSET_ROOT + '/canadian-wetland-inventory-v3a-classification').select(0);
  var peatmapFc = ee.FeatureCollection(ASSET_ROOT + '/PEATMAP_Canada');
  var nbac      = ee.FeatureCollection(ASSET_ROOT + '/NBAC_1972to2024_20250506');
  var tag       = 'peatml' + t;

  var cwiBase = CWI_WETLAND_CLASSES_ONLY ? cwi.gte(1).and(cwi.lte(5)).unmask(0)
                                         : cwi.mask().gt(0);

  function yearProducts(year) {
    var start    = ee.Date.fromYMD(year, 1, 1);
    var burnDate = mcd64.filterDate(start, start.advance(1, 'year')).max().toInt16();
    var proj     = burnDate.projection();

    var burnModis = burnDate.gt(0).toByte().updateMask(canadaMask);
    var burnNbac  = ee.Image().byte()
      .paint(nbac.filter(ee.Filter.eq('YEAR', year)), 1).unmask(0)
      .reproject(proj).updateMask(canadaMask);

    var cwiM     = cwiBase.toByte().updateMask(canadaMask).reproject(proj);
    var peatmlM  = peatml.unmask(0).toByte().updateMask(canadaMask).reproject(proj);
    var peatmapM = ee.Image().byte().paint(peatmapFc, 1).unmask(0)
      .updateMask(canadaMask).reproject(proj);

    var cwiMod = burnModis.and(cwiM), mlMod = burnModis.and(peatmlM), pmMod = burnModis.and(peatmapM);

    return {
      burn_modis: burnModis, burn_nbac: burnNbac,
      overlap_cwi_modis: cwiMod, overlap_ml_modis: mlMod, overlap_pm_modis: pmMod,
      overlap_cwi_nbac: burnNbac.and(cwiM), overlap_ml_nbac: burnNbac.and(peatmlM),
      overlap_pm_nbac: burnNbac.and(peatmapM),
      agree_cwi_ml: cwiMod.and(mlMod), cwi_only_vs_ml: cwiMod.and(mlMod.not()),
      ml_only_vs_cwi: mlMod.and(cwiMod.not()),
      agree_cwi_pm: cwiMod.and(pmMod), cwi_only_vs_pm: cwiMod.and(pmMod.not()),
      pm_only_vs_cwi: pmMod.and(cwiMod.not()),
      agree_ml_pm: mlMod.and(pmMod), ml_only_vs_pm: mlMod.and(pmMod.not()),
      pm_only_vs_ml: pmMod.and(mlMod.not())
    };
  }

  var features = CANADA_YEARS.map(function(year) {
    var p = yearProducts(year);
    function a(key) { return areaKm2(p[key], CANADA_BBOX, 500); }
    var props = {year: year};
    props['burned_area_modis_km2']                 = a('burn_modis');
    props['burned_area_nbac_km2']                  = a('burn_nbac');
    props['overlap_cwi_modis_km2']                 = a('overlap_cwi_modis');
    props['overlap_' + tag + '_modis_km2']         = a('overlap_ml_modis');
    props['overlap_peatmap_modis_km2']             = a('overlap_pm_modis');
    props['overlap_cwi_nbac_km2']                  = a('overlap_cwi_nbac');
    props['overlap_' + tag + '_nbac_km2']          = a('overlap_ml_nbac');
    props['overlap_peatmap_nbac_km2']              = a('overlap_pm_nbac');
    props['agree_cwi_' + tag + '_km2']             = a('agree_cwi_ml');
    props['agree_cwi_peatmap_km2']                 = a('agree_cwi_pm');
    props['agree_' + tag + '_peatmap_km2']         = a('agree_ml_pm');
    props['cwi_only_vs_' + tag + '_km2']           = a('cwi_only_vs_ml');
    props[tag + '_only_vs_cwi_km2']                = a('ml_only_vs_cwi');
    props['cwi_only_vs_peatmap_km2']               = a('cwi_only_vs_pm');
    props['peatmap_only_vs_cwi_km2']               = a('pm_only_vs_cwi');
    props[tag + '_only_vs_peatmap_km2']            = a('ml_only_vs_pm');
    props['peatmap_only_vs_' + tag + '_km2']       = a('pm_only_vs_ml');
    return ee.Feature(null, props);
  });

  var name = 'Canada_MODIS_NBAC_peat_overlap_summary_3way_' +
             CANADA_YEARS[0] + '_' + CANADA_YEARS[CANADA_YEARS.length - 1] +
             '_CanadaMask_PeatML' + t;
  Export.table.toDrive({
    collection: ee.FeatureCollection(features),
    description: name,
    folder: DRIVE_FOLDER,
    fileNamePrefix: name,
    fileFormat: 'CSV'
  });
}


// ============================================================================
// STEP 4 - Canada: annual last-burn month (YYYYMM) from MODIS MCD64A1
// ============================================================================
// Value = YYYYMM of the last month in the year a pixel burned (masked if
// unburned). Exported in the Canada Atlas Lambert projection (EPSG:3979), the
// CRS of the CWI raster, for the pixel-level MODIS x CWI check.
// (The original export added 1 to the month, so values were shifted by one
// month; the downstream check only uses "burned > 0", so results are unaffected.)

function lastBurnYYYYMM(year) {
  var start = ee.Date.fromYMD(year, 1, 1);
  var months = ee.List.sequence(0, 11);
  var ymCollection = ee.ImageCollection.fromImages(months.map(function(k) {
    var d0 = start.advance(ee.Number(k), 'month');
    var burned = mcd64.filterDate(d0, d0.advance(1, 'month')).mosaic().gt(0);
    var yyyymm = ee.Number(d0.get('year')).multiply(100).add(ee.Number(d0.get('month')));
    return ee.Image.constant(yyyymm).toInt().updateMask(burned).rename('last_burn_yyyymm');
  }));
  return ymCollection.max().toInt().set('year', year);
}

function step4_canadaLastBurn(year) {
  var name = 'Canada_MCD64A1_lastBurn_YYYYMM_' + year;
  Export.image.toDrive({
    image: lastBurnYYYYMM(year),
    description: name,
    folder: DRIVE_FOLDER,
    fileNamePrefix: name,
    region: CANADA_BBOX,
    crs: 'EPSG:3979',
    scale: 500,
    maxPixels: 1e13
  });
}


// ============================================================================
// RUN
// ============================================================================

if (RUN.step0_peatmlThresholds) step0_peatmlThresholds();

if (RUN.step1_gfasPeat) THRESHOLDS.forEach(step1_gfasPeat);

if (RUN.step2_burnedPeat1deg) {
  // 5 thresholds x 11 years x 10 latitude bands = 550 export tasks.
  // Narrow THRESHOLDS / BURNED_1DEG_YEARS to submit fewer at a time.
  THRESHOLDS.forEach(function(t) {
    BURNED_1DEG_YEARS.forEach(function(year) { step2_burnedPeat1deg(t, year); });
  });
}

if (RUN.step3_canadaOverlap) THRESHOLDS.forEach(step3_canadaOverlap);

if (RUN.step4_canadaLastBurn) LASTBURN_YEARS.forEach(step4_canadaLastBurn);

print('Export tasks submitted - start them from the Tasks tab.');
