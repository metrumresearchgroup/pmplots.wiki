Proposal for aliasing canonical names
================
kyleb
2026-04-24

``` r
library(dplyr)
library(pmplots)
library(yspec)
```

# Load the data set

``` r
data <- pmplots_data_obs()
```

# Current behavior

When the user’s data set contains `TAFD` but not `TIME`, certain plots
fail with no workaroud besides changing the data.

``` r
exists("TIME", data)
```

    ## [1] FALSE

``` r
exists("TAD", data)
```

    ## [1] FALSE

``` r
try(npde_panel(data))
```

    ## Error : column TIME is required in the data set

``` r
try(npde_tad(data))
```

    ## Error : column TAD is required in the data set

# Proposed behavior

The user will be able to set aliases to these canonical names

``` r
set_aliases(TIME = "TAFD", TAD = "TALD")
```

We can decide if the new name should be on the left or the right.

With these aliases, whenever pmplots is expecting `TIME` it will use
`TAFD` instead.

``` r
npde_panel(data)
```

![](aliases_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->

``` r
npde_tad(data)
```

![](aliases_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->

# Limits

This would only apply to certain canonical names

``` r
unlist(unname(pmplots:::pm_axis_data$col))
```

    ##  [1] "CWRES"  "CWRESI" "RES"    "WRES"   "TIME"   "TAD"    "TAFD"   "PRED"  
    ##  [9] "IPRED"  "DV"     "NPDE"

For example, in your data set, “PRED” is there as “PREDICTED”, you can
alias that

``` r
data <- rename(data, PREDICTED = PRED)

try(dv_pred(data))
```

    ## Error : column PRED is required in the data set

``` r
set_aliases(PRED = "PREDICTED")

dv_pred(data)
```

![](aliases_files/figure-gfm/unnamed-chunk-10-1.png)<!-- -->

But you can’t alias `WT`

``` r
try(set_aliases(WT = "WEIGHT"))
```

    ## Error in set_aliases(WT = "WEIGHT") : 
    ##   only certain columns can be aliased; see `pmplots::pm_axis_data$col`.
