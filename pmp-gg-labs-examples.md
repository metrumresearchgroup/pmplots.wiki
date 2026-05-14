pmp-gg-labs and pm-gg-labs examples (gh-122)
================
kyleb
2026-05-14

``` r
library(dplyr)
library(pmplots)
library(yspec)
```

# Load the data set

``` r
data <- pmplots_data_obs()
```

# Load the spec

``` r
sfile <- system.file("spec.yaml", package = "pmplots")

spec <- ys_load(sfile)
```

## Customize the spec

Critical step since we want to lean more on the spec now

``` r
spec <- ys_extend(spec) %>% ys_namespace("pk")

fl <- ys_flags(spec)

labs <- list(ETA1 = "ETA-CL", ETA2 = "ETA-V", ETA3 = "ETA-KA",
             NPDE = "npde", RES = "Residual")
```

# Series with auto labels

``` r
data <- pm_label_columns(data, spec, labs)
```

## DV PRED

``` r
dv_pred(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->

``` r
dv_ipred(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-2.png)<!-- -->

## NPDE

``` r
npde_time(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->

``` r
npde_tad(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-2.png)<!-- -->

``` r
npde_pred(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-3.png)<!-- -->

``` r
npde_hist(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-4.png)<!-- -->

``` r
npde_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-5.png)<!-- -->

``` r
npde_cont(data, x = fl$contCov)
```

    ## $WT

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-6.png)<!-- -->

    ## 
    ## $SCR

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-7.png)<!-- -->

    ## 
    ## $ALB

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-8.png)<!-- -->

    ## 
    ## $AGE

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-9.png)<!-- -->

``` r
npde_cat(data, x = fl$catCov)
```

    ## $CPc

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-10.png)<!-- -->

    ## 
    ## $STUDYc

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-11.png)<!-- -->

    ## 
    ## $RF

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-12.png)<!-- -->

## CWRES

``` r
cwres_time(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->

``` r
cwres_tad(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-2.png)<!-- -->

``` r
cwres_pred(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-3.png)<!-- -->

``` r
cwres_hist(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-4.png)<!-- -->

``` r
cwres_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-5.png)<!-- -->

``` r
cwres_cont(data, x = fl$contCov)
```

    ## $WT

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-6.png)<!-- -->

    ## 
    ## $SCR

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-7.png)<!-- -->

    ## 
    ## $ALB

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-8.png)<!-- -->

    ## 
    ## $AGE

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-9.png)<!-- -->

``` r
cwres_cat(data, x = fl$catCov)
```

    ## $CPc

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-10.png)<!-- -->

    ## 
    ## $STUDYc

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-11.png)<!-- -->

    ## 
    ## $RF

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-12.png)<!-- -->

## Displays

``` r
npde_panel(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->

``` r
cwres_panel(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-2.png)<!-- -->

``` r
npde_hist_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-3.png)<!-- -->

``` r
cwres_hist_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-4.png)<!-- -->

``` r
npde_covariate(data, x = fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-5.png)<!-- -->

``` r
cwres_covariate(data, x = fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-6.png)<!-- -->

``` r
eta_covariate(data, y = "ETA1", x = fl$contCov)
```

    ## $ETA1

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-7.png)<!-- -->

## Wrap

``` r
wrap_dv_preds(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->

``` r
wrap_eta_cont(data, x = fl$contCov, y = "ETA1")
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-2.png)<!-- -->

``` r
wrap_hist(data, x = fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-3.png)<!-- -->

``` r
wrap_res_time(data, y = c("NPDE", "CWRES", "RES"))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-4.png)<!-- -->

``` r
wrap_cont_cat(data, x = "RF", y = fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-5.png)<!-- -->

``` r
wrap_cont_cont(
  data,
  x = fl$contCov,
  y = "AAG",
  scales = "free_x",
  use_labels = TRUE
)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-6.png)<!-- -->

## Pairs plots

Defaults to line break at unit

``` r
pairs_plot(data, fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-11-1.png)<!-- -->

``` r
pairs_plot(data, fl$contCov, unit_break = FALSE)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-11-2.png)<!-- -->

# Relabeled

``` r
data <- pm_label_rm(data)
```

## Single pmplot

``` r
p <- dv_pred(data)

p
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-1.png)<!-- -->

``` r
p <- pmp_relabel(p, spec)

p
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-2.png)<!-- -->

## List of pmplots

``` r
p <- dv_preds(data) %>% pmp_relabel(spec)
```

``` r
pm_grid(p)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-15-1.png)<!-- -->

# Relabel patchwork

``` r
data <- pm_label_rm(data)

p <- npde_panel(data)

class(p)[[1]]
```

    ## [1] "patchwork"

``` r
p
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-17-1.png)<!-- -->

``` r
pmp_relabel(p, spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-18-1.png)<!-- -->

## Relabel ggplots

``` r
p1 <- ggplot(data, aes(TIME, DV)) + geom_point()
p2 <- ggplot(data, aes(TIME, RES)) + geom_point()

pm_relabel(p1, spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-19-1.png)<!-- -->

``` r
pm_relabel(list(p1, p2), spec, labs) %>% pm_grid()
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-20-1.png)<!-- -->

## Relabel wrapped plots

``` r
p <- wrap_cont_time(data, y = c("WT", "RES"))
```

``` r
pmp_relabel_wrap(p, spec, labs)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-22-1.png)<!-- -->

``` r
pmp_relabel_wrap(p, spec, labs, unit_break = TRUE)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-22-2.png)<!-- -->

## Relabel pairs plots

``` r
p <- pairs_plot(data, c("WT", "SCR"))

p
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-23-1.png)<!-- -->

By default, we break at the unit; can opt out

``` r
p <- pmp_relabel_pairs(p, spec, labs)

p
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-24-1.png)<!-- -->

Optionally, break long labels

``` r
p <- pairs_plot(data, c("AAG", "AST", "ALT"))

pmp_relabel_pairs(p, spec, labs, f_break = 20)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-25-1.png)<!-- -->

## Override with labs

``` r
p <- res_pred(data)

tmp <- list(RES = "Model residuals", PRED = "Pedict")

pmp_relabel(p, spec, tmp)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-26-1.png)<!-- -->

## Relabel at

``` r
data <- pm_label_rm(data)

p <- dv_preds(data)

p <- relabel_at(p, "IPRED", spec)
```

``` r
pm_grid(p)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-28-1.png)<!-- -->

``` r
p <- dv_preds(data)

p <- relabel_at(p, re = "PRED", spec = spec)

pm_grid(p)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-28-2.png)<!-- -->

## Lower level labeling

### Relabel pmplot

``` r
p <- dv_pred(data)

p + pmp_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-29-1.png)<!-- -->

### Relabel ggplot

``` r
p <- ggplot(data, aes(TIME, DV)) + geom_point()

p + pm_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-30-1.png)<!-- -->

### Relabel patchwork

``` r
pp <- p + p
```

``` r
pp & pm_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-32-1.png)<!-- -->

### Redirect lookup

``` r
p + pm_gg_labs(spec, x = "STUDYc")
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-33-1.png)<!-- -->

### Bypass lookup

``` r
p + pm_gg_labs(spec, y = I("dependent variable"))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-34-1.png)<!-- -->

### Dynamically break a long x or y axis label

Could be some trial and error, but beats doing it yourself in the spec

``` r
dv_preds(data) %>%
  pm_grid() & pmp_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-35-1.png)<!-- -->

``` r
dv_preds(data) %>%
  pm_grid() & pmp_gg_labs(spec, x_break = 25)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-37-1.png)<!-- -->

### Dynamically break a specific column

`x_break` and `y_break` just break the x- or y- axis label.

For composite plots, this might not be straightfoward.

Use `var_break` to name a specific column and break that axis title
wherever it appears.

``` r
spec2 <- update_short(spec, TIME = "Time after the very first dose")
```

``` r
npde_panel(data) & pmp_gg_labs(spec2)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-40-1.png)<!-- -->

``` r
npde_panel(data) &
  pmp_gg_labs(spec2, var_break = c(TIME = 25, TAD = 10))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-41-1.png)<!-- -->

## General label breaking

``` r
p <- ggplot(data, aes(TIME, DV)) + geom_point()
p <- p + labs(x = "Time after very first dose (hr)",
              y = "CX1123 unbound concentration (ng/mL)")
```

Break according to variable name

``` r
p + pm_gg_break(TIME = 15, DV = 18)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-43-1.png)<!-- -->

Break according to aesthetic name

``` r
p + pm_gg_break_aes(x = 15, y = 18)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-44-1.png)<!-- -->

Break a patchwork plot

``` r
p <- npde_panel(data)
p & pm_gg_break(PRED = 15, TAD = 12)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-45-1.png)<!-- -->

# Label other aesthetics

This is *only* supported by the general ggplot handlers; pmplots doesn’t
isn’t set up to do a great job handling color, fill, linetype, shape;
but this should be totally doable through `pm_gg_labs()`.

## Color

``` r
p <- ggplot(data, aes(TIME, DV, color = factor(CP))) + geom_point()
```

x, y, and color get labeled

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-47-1.png)<!-- -->

## Fill

``` r
p <- ggplot(data, aes(CPc, HT, fill = factor(CP))) + geom_boxplot()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-49-1.png)<!-- -->

## Linetype

``` r
dd <- filter(data, ID==first(ID), .by = CPc)

p <- ggplot(dd, aes(TIME, DV, lty = factor(CP))) + geom_line()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-51-1.png)<!-- -->

## Shape

``` r
p <- ggplot(dd, aes(TIME, DV, shape = factor(CP))) + geom_point()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-53-1.png)<!-- -->
