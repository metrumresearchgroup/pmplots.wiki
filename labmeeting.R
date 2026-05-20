
library(dplyr)
library(pmplots)
library(yspec)
library(patchwork)

options(pillar.width = Inf)

theme_set(theme_bw() + theme(legend.position = "top"))

data <- pmplots_data_obs()

head(data)

spec <- ys_load("spec.yaml")

wrap_dv_preds(data, ncol = 1)


#' ## Customize the spec
#'
#' Critical step since we want to lean more on the spec now
spec <- ys_extend(spec)

pkspec <- ys_namespace(spec, "pk")
erspec <- ys_namespace(spec, "er")

%>% ys_namespace("pk") %>% ys_namespace("er")



spec$DV

fl <- ys_flags(spec)

labs <- list(ETA1 = "ETA-CL", ETA2 = "ETA-V", ETA3 = "ETA-KA",
             NPDE = "npde", RES = "Residual")

data <- ys_factors(data, spec, STUDY)
id <- slice(data, 1, .by = ID)

ggplot(data, aes(x = TIME, y = DV, colour = STUDY)) +
  geom_point() + facet_wrap(~STUDY) +
  pm_gg_labs(spec, y = "DNDV")

xTIME <- "Time (days)"
ggplot(data, aes(x = TIME, y = DV, colour = STUDY)) +
  geom_point() + facet_wrap(~STUDY) +
  labs(x = xTIME)

dv_pred(data) + pm_gg_labs(spec)


# pm_label_columns
dd <- pm_label_columns(data, spec)
dv_pred(dd)

# Patchwork add
npde_panel(data) & pm_gg_labs(spec, col_break = c(PRED = 15))

sp <- ys_select(spec, PRED)
npde_panel(dd) %>% pmp_relabel(sp, x_break = 15)

# facets
wrap_dv_preds(data) + pmp_gg_labs(spec)

# relabel
p <- cwres_panel(data)

# pmp_relabel_pairs
pairs_plot(id, c("WT", "ALB")) %>% pmp_relabel_pairs(spec)

# pmp_relabel_facet
wrap_dv_preds(data) %>%
  pmp_relabel_wrap(spec, f_break = 25) %>%
  pmp_relabel(spec)

