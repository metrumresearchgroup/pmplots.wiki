#' ---
#' output: github_document
#' title: pmp-gg-labs and pm-gg-labs examples
#' ---
#'

library(dplyr)
library(pmplots)
library(yspec)

#+ setup, include=FALSE
knitr::opts_chunk$set(fig.width = 5, fig.height = 5)

#' # Load the data set
data <- pmplots_data_obs()

#' # Load the spec
sfile <- system.file("spec.yaml", package = "pmplots")

spec <- ys_load(sfile)

#' ## Customize the spec
#'
#' Critical step since we want to lean more on the spec now
spec <- ys_extend(spec) %>% ys_namespace("pk")

fl <- ys_flags(spec)

labs <- list(ETA1 = "ETA-CL", ETA2 = "ETA-V", ETA3 = "ETA-KA",
             NPDE = "npde", RES = "Residual")

data <- pm_label_columns(data, spec, labs)

#' # DV PRED

dv_pred(data)

dv_ipred(data)

#' # NPDE

npde_time(data)

npde_tad(data)

npde_pred(data)

npde_hist(data)

npde_q(data)


#' # CWRES
cwres_time(data)

cwres_tad(data)

cwres_pred(data)

cwres_hist(data)

cwres_q(data)

#' # Displays
#'
#+ fig.height = 7
npde_panel(data)

cwres_panel(data)

npde_covariate(data, x = fl$contCov)

cwres_covariate(data, x = fl$contCov)

eta_covariate(data, y = "ETA1", x = fl$contCov)

#' # Wrap

#+ fig.height = 4, fig.width = 6
wrap_dv_preds(data)

wrap_eta_cont(data, x = fl$contCov, y = "ETA1")

wrap_hist(data, x = fl$contCov)

wrap_res_time(data, y = c("NPDE", "CWRES", "RES"))

wrap_cont_cat(data, x = "RF", y = fl$contCov)

wrap_cont_cont(
  data,
  x = fl$contCov,
  y = "AAG",
  scales = "free_x",
  use_labels = TRUE
)


#' # Pairs plots
#'
#' Defaults to line break at unit

#+ fig.width = 6, fig.height = 6
pairs_plot(data, fl$contCov)

pairs_plot(data, fl$contCov, unit_break = FALSE)

#' # Relabel patchwork
data <- pm_label_rm(data)

p <- npde_panel(data)

class(p)[[1]]

p

pmp_relabel(p, spec)

#' # Relabel at
#'
data <- pm_label_rm(data)

p <- dv_preds(data)

p <- relabel_at(p, "IPRED", spec)

#+ fig.width = 6, fig.height = 4
pm_grid(p)

p <- dv_preds(data)

p <- relabel_at(p, re = "PRED", spec = spec)

pm_grid(p)

