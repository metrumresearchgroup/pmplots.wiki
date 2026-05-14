#' ---
#' output: github_document
#' title: pmp-gg-labs and pm-gg-labs examples (gh-122)
#' ---
#'

#+ message = FALSE
library(dplyr)
library(pmplots)
library(yspec)

#+ setup, include=FALSE
knitr::opts_chunk$set(fig.width = 5, fig.height = 5, message = FALSE)
theme_set(theme_bw() + theme(legend.position = "top"))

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


#' # Series with auto labels
#'
data <- pm_label_columns(data, spec, labs)

#' ## DV PRED

dv_pred(data)

dv_ipred(data)

#' ## NPDE

npde_time(data)

npde_tad(data)

npde_pred(data)

npde_hist(data)

npde_q(data)

npde_cont(data, x = fl$contCov)

npde_cat(data, x = fl$catCov)

#' ## CWRES
cwres_time(data)

cwres_tad(data)

cwres_pred(data)

cwres_hist(data)

cwres_q(data)

cwres_cont(data, x = fl$contCov)

cwres_cat(data, x = fl$catCov)

#' ## Displays
#'
#+ fig.height = 7
npde_panel(data)

cwres_panel(data)

npde_hist_q(data)

cwres_hist_q(data)

npde_covariate(data, x = fl$contCov)

cwres_covariate(data, x = fl$contCov)

eta_covariate(data, y = "ETA1", x = fl$contCov)

#' ## Wrap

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


#' ## Pairs plots
#'
#' Defaults to line break at unit

#+ fig.width = 6, fig.height = 6
pairs_plot(data, fl$contCov)

pairs_plot(data, fl$contCov, unit_break = FALSE)


#' # Relabeled
data <- pm_label_rm(data)

#' ## Single pmplot
p <- dv_pred(data)

p

p <- pmp_relabel(p, spec)

p

#' ## List of pmplots
p <- dv_preds(data) %>% pmp_relabel(spec)

#+ fig.width = 8, fig.height = 4
pm_grid(p)


#' # Relabel patchwork
data <- pm_label_rm(data)

p <- npde_panel(data)

class(p)[[1]]

#+ fig.height = 8
p

#+ fig.height = 8
pmp_relabel(p, spec)

#' ## Relabel ggplots

p1 <- ggplot(data, aes(TIME, DV)) + geom_point()
p2 <- ggplot(data, aes(TIME, RES)) + geom_point()

pm_relabel(p1, spec)

#+ fig.width = 8, fig.height = 4
pm_relabel(list(p1, p2), spec, labs) %>% pm_grid()


#' ## Relabel wrapped plots
p <- wrap_cont_time(data, y = c("WT", "RES"))

#+ fig.width = 8, fig.height = 4
pmp_relabel_wrap(p, spec, labs)

pmp_relabel_wrap(p, spec, labs, unit_break = TRUE)

#' ## Relabel pairs plots
p <- pairs_plot(data, c("WT", "SCR"))

p

#' By default, we break at the unit; can opt out
p <- pmp_relabel_pairs(p, spec, labs)

p

#' Optionally, break long labels
p <- pairs_plot(data, c("AAG", "AST", "ALT"))

pmp_relabel_pairs(p, spec, labs, f_break = 20)


#' ## Override with labs
#'
p <- res_pred(data)

tmp <- list(RES = "Model residuals", PRED = "Pedict")

pmp_relabel(p, spec, tmp)

#' ## Relabel at
#'
data <- pm_label_rm(data)

p <- dv_preds(data)

p <- relabel_at(p, "IPRED", spec)

#+ fig.width = 9, fig.height = 4
pm_grid(p)

p <- dv_preds(data)

p <- relabel_at(p, re = "PRED", spec = spec)

pm_grid(p)


#' ## Lower level labeling
#'
#'
#' ### Relabel pmplot
p <- dv_pred(data)

p + pmp_gg_labs(spec)

#' ### Relabel ggplot
p <- ggplot(data, aes(TIME, DV)) + geom_point()

p + pm_gg_labs(spec)

#' ### Relabel patchwork
pp <- p + p

#+ fig.width = 9, fig.height = 4
pp & pm_gg_labs(spec)

#' ### Redirect lookup
#'
p + pm_gg_labs(spec, x = "STUDYc")


#' ### Bypass lookup
#'
p + pm_gg_labs(spec, y = I("dependent variable"))


#' ### Dynamically break a long x or y axis label
#'
#' Could be some trial and error, but beats doing
#' it yourself in the spec
#'

#+ fig.height = 4
dv_preds(data) %>%
  pm_grid() & pmp_gg_labs(spec)
#+

#+ fig.height = 4
dv_preds(data) %>%
  pm_grid() & pmp_gg_labs(spec, x_break = 25)
#+

#' ### Dynamically break a specific column
#'
#' `x_break` and `y_break` just break the x- or y- axis
#' label.
#'
#' For composite plots, this might not be straightfoward.
#'
#' Use `var_break` to name a specific column and break
#' that axis title wherever it appears.
spec2 <- update_short(spec, TIME = "Time after the very first dose")

#+ fig.height = 7
npde_panel(data) & pmp_gg_labs(spec2)

#+ fig.height = 7
npde_panel(data) &
  pmp_gg_labs(spec2, var_break = c(TIME = 25, TAD = 10))


#' ## General label breaking
#'
p <- ggplot(data, aes(TIME, DV)) + geom_point()
p <- p + labs(x = "Time after very first dose (hr)",
              y = "CX1123 unbound concentration (ng/mL)")

#' Break according to variable name
p + pm_gg_break(TIME = 15, DV = 18)

#' Break according to aesthetic name
p + pm_gg_break_aes(x = 15, y = 18)

#' Break a patchwork plot
p <- npde_panel(data)
p & pm_gg_break(PRED = 15, TAD = 12)


#' # Label other aesthetics
#'
#' This is _only_ supported by the general ggplot handlers; pmplots doesn't
#' isn't set up to do a great job handling color, fill, linetype, shape; but
#' this should be totally doable through `pm_gg_labs()`.
#'
#' ## Color
#'
p <- ggplot(data, aes(TIME, DV, color = factor(CP))) + geom_point()

#' x, y, and color get labeled
#'
#+ fig.width = 7, fig.height = 5
p + (p + pm_gg_labs(spec))

#' ## Fill
#'
p <- ggplot(data, aes(CPc, HT, fill = factor(CP))) + geom_boxplot()

#+ fig.width = 9
p + (p + pm_gg_labs(spec))


#' ## Linetype
#'
dd <- filter(data, ID==first(ID), .by = CPc)

p <- ggplot(dd, aes(TIME, DV, lty = factor(CP))) + geom_line()

#+ fig.width = 9
p + (p + pm_gg_labs(spec))

#' ## Shape
#'

p <- ggplot(dd, aes(TIME, DV, shape = factor(CP))) + geom_point()

#+ fig.width = 9
p + (p + pm_gg_labs(spec))

