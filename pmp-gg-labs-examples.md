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

data <- pm_label_columns(data, spec, labs)
```

# DV PRED

``` r
dv_pred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->

``` r
dv_ipred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-5-2.png)<!-- -->

# NPDE

``` r
npde_time(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->

``` r
npde_tad(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-2.png)<!-- -->

``` r
npde_pred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-3.png)<!-- -->

``` r
npde_hist(data)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-4.png)<!-- -->

``` r
npde_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-6-5.png)<!-- -->

# CWRES

``` r
cwres_time(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->

``` r
cwres_tad(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-2.png)<!-- -->

``` r
cwres_pred(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-3.png)<!-- -->

``` r
cwres_hist(data)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-4.png)<!-- -->

``` r
cwres_q(data)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-7-5.png)<!-- -->

# Displays

``` r
npde_panel(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->

``` r
cwres_panel(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-2.png)<!-- -->

``` r
npde_covariate(data, x = fl$contCov)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-3.png)<!-- -->

``` r
cwres_covariate(data, x = fl$contCov)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-4.png)<!-- -->

``` r
eta_covariate(data, y = "ETA1", x = fl$contCov)
```

    ## $ETA1

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-8-5.png)<!-- -->

# Wrap

``` r
wrap_dv_preds(data)
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->

``` r
wrap_eta_cont(data, x = fl$contCov, y = "ETA1")
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-2.png)<!-- -->

``` r
wrap_hist(data, x = fl$contCov)
```

    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-3.png)<!-- -->

``` r
wrap_res_time(data, y = c("NPDE", "CWRES", "RES"))
```

    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-4.png)<!-- -->

``` r
wrap_cont_cat(data, x = "RF", y = fl$contCov)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-5.png)<!-- -->

``` r
wrap_cont_cont(
  data,
  x = fl$contCov,
  y = "AAG",
  scales = "free_x",
  use_labels = TRUE
)
```

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-9-6.png)<!-- -->

# Pairs plots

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

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->

``` r
pairs_plot(data, fl$contCov, unit_break = FALSE)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-10-2.png)<!-- -->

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

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-11-1.png)<!-- -->

``` r
pmp_relabel(p, spec)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `stat_bin()` using `bins = 30`. Pick better value `binwidth`.

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-11-2.png)<!-- -->

# Relabel at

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

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-1.png)<!-- -->

``` r
p <- dv_preds(data)

p <- relabel_at(p, re = "PRED", spec = spec)

pm_grid(p)
```

    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'
    ## `geom_smooth()` using formula = 'y ~ x'

![](pmp-gg-labs-examples_files/figure-gfm/unnamed-chunk-13-2.png)<!-- -->
