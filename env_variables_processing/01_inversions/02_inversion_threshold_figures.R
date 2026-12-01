# =============================================================================
# Inversion flux over burned peat: regional split across PeatML thresholds
# =============================================================================
# Used for:   Fig. S3 (50 % and 20 % panels) and threshold-sensitivity figure.
# Author:     Johanna Schoenecker
#
# Input:  output/inversions/annual_flux_by_region_peat<THR>.csv
#         (from 01_inversion_flux_over_burned_peat.R)
# Output: output/inversions/region_flux_faceted_by_threshold.png
#         output/inversions/threshold_sensitivity_4panel.png / .pdf
#         output/inversions/threshold_by_region_flux_wide.csv
# =============================================================================

library(here)
library(tidyverse)
library(patchwork)

out_dir    <- here("output", "inversions")
thresholds <- c(10, 20, 30, 40, 50)

all_thr <- map_dfr(thresholds, function(thr) {
  f <- file.path(out_dir, paste0("annual_flux_by_region_peat", thr, ".csv"))
  if (!file.exists(f)) { warning("Missing: ", f); return(NULL) }
  read_csv(f, show_col_types = FALSE) %>% mutate(thr_num = thr)
}) %>%
  filter(region != "Other") %>%
  mutate(region    = factor(region, levels = c("Tropical", "Northern")),
         threshold = factor(thr_num, levels = thresholds))

# --- Summary table ---------------------------------------------------------------
summary_wide <- all_thr %>%
  select(year, region, threshold, flux_post_TgC) %>%
  pivot_wider(names_from = threshold, values_from = flux_post_TgC,
              names_prefix = "peat") %>%
  arrange(region, year)
write_csv(summary_wide, file.path(out_dir, "threshold_by_region_flux_wide.csv"))

# --- Fig. S3: stacked regional flux, one panel per threshold ----------------------
p_stack <- ggplot(mutate(all_thr, panel = factor(paste0("PeatML ≥", thr_num, "%"),
                                                 levels = paste0("PeatML ≥", thresholds, "%"))),
                  aes(x = year, y = flux_post_TgC, fill = region)) +
  geom_col(position = "stack", width = 0.7, colour = "white", linewidth = 0.2) +
  geom_hline(yintercept = 0, linewidth = 0.4, colour = "grey40") +
  facet_wrap(~ panel, ncol = 1, strip.position = "right") +
  scale_x_continuous(breaks = unique(all_thr$year)) +
  scale_fill_manual(values = c(Tropical = "#FF3333", Northern = "#3399FF")) +
  labs(x = "Year", y = expression("Flux (Tg C yr"^{-1}*")"), fill = "Region") +
  theme_classic() +
  theme(legend.position = "bottom", strip.text = element_text(face = "bold"))

ggsave(file.path(out_dir, "region_flux_faceted_by_threshold.png"),
       p_stack, width = 8, height = 12, dpi = 300)

# --- Threshold-sensitivity 4-panel figure ----------------------------------------
warm_ramp   <- colorRampPalette(c("#F4A259", "#E67E22", "#C0392B", "#7B341E", "#4A2C1A"))
thr_colours <- setNames(warm_ramp(length(thresholds)), as.character(thresholds))
thr_labels  <- paste0("PeatML ≥", thresholds, "%")

base_theme <- theme_bw(base_size = 11) +
  theme(panel.grid.minor = element_blank(),
        panel.grid.major = element_line(colour = "grey92", linewidth = 0.3),
        strip.background = element_rect(fill = "grey95", colour = NA),
        strip.text       = element_text(face = "bold", size = 9.5),
        axis.text        = element_text(size = 8.5, colour = "grey20"),
        plot.title       = element_text(face = "bold", size = 11),
        legend.position  = "bottom")

make_panel <- function(yvar, ylab, ttl) {
  ggplot(all_thr, aes(x = year, y = .data[[yvar]], colour = threshold, group = threshold)) +
    geom_hline(yintercept = 0, linewidth = 0.3, colour = "grey60") +
    geom_line(linewidth = 0.7) +
    geom_point(size = 1.6) +
    facet_wrap(~ region, ncol = 1, scales = "free_y") +
    scale_x_continuous(breaks = unique(all_thr$year)) +
    scale_colour_manual(values = thr_colours, labels = thr_labels, name = "Peat threshold") +
    labs(title = ttl, x = "Year", y = ylab) +
    base_theme
}

combined <- (make_panel("burned_peat_Mha", "Burned peat area (Mha)", "Burned peat area") |
             make_panel("flux_post_TgC", expression("Flux (Tg C yr"^{-1}*")"),
                        "Posterior flux over burned peat cells")) +
  plot_layout(guides = "collect") +
  plot_annotation(tag_levels = "a", tag_prefix = "(", tag_suffix = ")") &
  theme(legend.position = "bottom")

ggsave(file.path(out_dir, "threshold_sensitivity_4panel.png"), combined, width = 11, height = 8, dpi = 400)
ggsave(file.path(out_dir, "threshold_sensitivity_4panel.pdf"), combined, width = 11, height = 8,
       device = cairo_pdf)

cat("Done. Figures written to", out_dir, "\n")
