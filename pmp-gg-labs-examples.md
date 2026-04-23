pmp-gg-labs and pm-gg-labs examples
================
kyleb
2026-04-22

``` r
library(dplyr)
```

    ## 
    ## Attaching package: 'dplyr'

    ## The following objects are masked from 'package:stats':
    ## 
    ##     filter, lag

    ## The following objects are masked from 'package:base':
    ## 
    ##     intersect, setdiff, setequal, union

``` r
library(pmplots)
```

    ## Loading required package: ggplot2

``` r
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
```

    ## Note: added 4 columns by extension.

``` r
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

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->

``` r
dv_ipred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-2.png)<!-- -->

## NPDE

``` r
npde_time(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->

``` r
npde_tad(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-2.png)<!-- -->

``` r
npde_pred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-3.png)<!-- -->

``` r
npde_hist(data)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-4.png)<!-- -->

``` r
npde_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-5.png)<!-- -->

## CWRES

``` r
cwres_time(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->

``` r
cwres_tad(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-2.png)<!-- -->

``` r
cwres_pred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-3.png)<!-- -->

``` r
cwres_hist(data)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-4.png)<!-- -->

``` r
cwres_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-5.png)<!-- -->

## Displays

``` r
npde_panel(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->

``` r
cwres_panel(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-2.png)<!-- -->

``` r
npde_covariate(data, x = fl$contCov)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-3.png)<!-- -->

``` r
cwres_covariate(data, x = fl$contCov)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-4.png)<!-- -->

``` r
eta_covariate(data, y = "ETA1", x = fl$contCov)
```

    ## $ETA1

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-5.png)<!-- -->

## Wrap

``` r
wrap_dv_preds(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->

``` r
wrap_eta_cont(data, x = fl$contCov, y = "ETA1")
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-2.png)<!-- -->

``` r
wrap_hist(data, x = fl$contCov)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-3.png)<!-- -->

``` r
wrap_res_time(data, y = c("NPDE", "CWRES", "RES"))
```

    ## `geom_smooth()` using formula = 'y ~ x'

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

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-11-1.png)<!-- -->

``` r
pairs_plot(data, fl$contCov, unit_break = FALSE)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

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

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-1.png)<!-- -->

``` r
p <- pmp_relabel(p, spec)

p
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-2.png)<!-- -->

## List of pmplots

``` r
p <- dv_preds(data) %>% pmp_relabel(spec)
```

``` r
pm_grid(p)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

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

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-17-1.png)<!-- -->

``` r
pmp_relabel(p, spec)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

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

## Relabel pairs plots

``` r
p <- pairs_plot(data, c("WT", "SCR"))

p
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-23-1.png)<!-- -->

``` r
p <- pmp_relabel_pairs(p, spec, labs)

p
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-23-2.png)<!-- -->

## Override with labs

``` r
p <- res_pred(data)

tmp <- list(RES = "Model residuals", PRED = "Pedict")

pmp_relabel(p, spec, tmp)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-24-1.png)<!-- -->

## Relabel at

``` r
data <- pm_label_rm(data)

p <- dv_preds(data)

p <- relabel_at(p, "IPRED", spec)
```

``` r
pm_grid(p)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-26-1.png)<!-- -->

``` r
p <- dv_preds(data)

p <- relabel_at(p, re = "PRED", spec = spec)

pm_grid(p)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-26-2.png)<!-- -->

## Lower level labeling

### Relabel pmplot

``` r
p <- dv_pred(data)

p + pmp_gg_labs(spec)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-27-1.png)<!-- -->

### Relabel ggplot

``` r
p <- ggplot(data, aes(TIME, DV)) + geom_point()

p + pm_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-28-1.png)<!-- -->

### Relabel patchwork

``` r
pp <- p + p
```

``` r
pp & pm_gg_labs(spec)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-30-1.png)<!-- -->

### Redirect lookup

``` r
p + pm_gg_labs(spec, x = "STUDYc")
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-31-1.png)<!-- -->

### Bypass lookup

``` r
p + pm_gg_labs(spec, y = I("dependent variable"))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-32-1.png)<!-- -->

### Dynamically break a long x or y axis label

Could be some trial and error, but beats doing it yourself in the spec

``` r
dv_preds(data) %>%
  pm_grid() & pmp_gg_labs(spec, x_break = 25)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-33-1.png)<!-- -->

# Label other aesthetics

## Color

``` r
p <- ggplot(data, aes(TIME, DV, color = factor(CP))) + geom_point()
```

x, y, and color get labeled

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-35-1.png)<!-- -->

## Fill

``` r
p <- ggplot(data, aes(CPc, HT, fill = factor(CP))) + geom_boxplot()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-37-1.png)<!-- -->

## Linetype

``` r
dd <- filter(data, ID==first(ID), .by = CPc)

p <- ggplot(dd, aes(TIME, DV, lty = factor(CP))) + geom_line()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-39-1.png)<!-- -->

## Shape

``` r
p <- ggplot(dd, aes(TIME, DV, shape = factor(CP))) + geom_point()
```

``` r
p + (p + pm_gg_labs(spec))
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-41-1.png)<!-- -->
