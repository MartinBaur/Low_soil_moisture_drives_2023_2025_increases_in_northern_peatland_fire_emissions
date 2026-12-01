# Peatland burned area vs soil moisture and FWI anomalies: scatter plots + regressions
# Basic version of peatland_burnedarea_regressions.R (same data, same fits, no legend or labels).
#
# Input: Peatland50threshold.xlsx. Row 1 = variable group, row 2 = region, data from row 3.
# Columns: Year | SM Boreal | SM Tropical | FWI Boreal | FWI Tropical |
#          ERA5 SM Boreal | ERA5 SM Tropical | Burned area Boreal (ha) | Burned area Tropical (ha)

library(readxl)

d <- as.data.frame(read_excel("Peatland50threshold.xlsx", skip = 2, col_names = FALSE, .name_repair = "minimal"))
names(d) <- c("year", "sm_n", "sm_t", "fwi_n", "fwi_t", "era5_n", "era5_t", "ba_n", "ba_t")
d$ba_n <- d$ba_n / 1e6   # hectares -> million ha
d$ba_t <- d$ba_t / 1e6

recent <- d$year >= 2023                          # 2023 onward plotted in purple
col <- ifelse(recent, "purple4", "forestgreen")

# Exponential fit y = a * exp(b * x), fitted as log(y) ~ x (Excel's exponential trendline);
# linear fit y = a + b * x for comparison
fit <- function(x, y, label) {
  m_exp <- lm(log(y) ~ x)
  m_lin <- lm(y ~ x)
  s <- summary(m_exp)
  cat(sprintf("%-28s exp: a = %.3f, b = %.3f, R2 = %.3f, p = %.4f | linear: R2 = %.3f, p = %.4f\n",
              label, exp(coef(m_exp)[1]), coef(m_exp)[2], s$r.squared, coef(s)[2, 4],
              summary(m_lin)$r.squared, coef(summary(m_lin))[2, 4]))
  m_exp
}

panel <- function(x, y, xlab, label) {
  m <- fit(x, y, label)
  plot(x, y, pch = 19, col = col, xlab = xlab, ylab = "Burned area (million ha)", ylim = c(0, max(y) * 1.05))
  if (coef(summary(m))[2, 4] < 0.05) {            # draw the curve only if significant
    xs <- seq(min(x), max(x), length.out = 100)
    lines(xs, exp(predict(m, data.frame(x = xs))), lty = 2)
  }
}

par(mfrow = c(2, 2))
panel(d$sm_n,  d$ba_n, "Soil moisture anomaly", "Northern, soil moisture")
panel(d$sm_t,  d$ba_t, "Soil moisture anomaly", "Tropical, soil moisture")
panel(d$fwi_n, d$ba_n, "FWI anomaly",           "Northern, FWI")
panel(d$fwi_t, d$ba_t, "FWI anomaly",           "Tropical, FWI")
