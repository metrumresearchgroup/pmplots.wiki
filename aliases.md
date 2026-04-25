Proposal for aliasing canonical names in pmplots
================
kyleb
2026-04-24

``` r
library(dplyr)
library(pmplots)
library(yspec)
```

# Overview

A proposal for allowing users to alias certain canonical names in
pmplots. The aliases apply only to this set of names that are assumed by
different functions.

For example, `dv_time()` expects columns named `DV` and `TIME`, in the
data set. If you are using `TAFD` instead of `TIME`, the alias would
allow you to call `dv_time()` and `pmplots` would use `data[["TAFD"]]`
for the independent variable.

The following examples show how you can establish aliases to these
canonical names. The axis labels will be handled through another
mechanism (the `yspec` object). When you set up an alias from `TAFD` to
`TIME` and use the spec to label the axis, it will look at the `TAFD`
spot in the spec for the title. More to come on that.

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
pm_set_aliases(TAFD = TIME, TALD = TAD)
```

The specification follows `tidyselect` rename syntax (`new = old` or
`alias = canonical name`).

With these aliases, whenever pmplots is expecting `TIME` it will use
`TAFD` instead.

``` r
npde_panel(data)
```

<img src="aliases_files/figure-gfm/unnamed-chunk-7-1.png" alt="" style="display: block; margin: auto;" />

``` r
npde_tad(data)
```

<img src="aliases_files/figure-gfm/unnamed-chunk-8-1.png" alt="" style="display: block; margin: auto;" />

# Limits

This would only apply to certain canonical names

``` r
unlist(unname(pmplots:::pm_axis_data$col))
```

    ##  [1] "CWRES"  "CWRESI" "RES"    "WRES"   "TIME"   "TAD"    "TAFD"   "PRED"  
    ##  [9] "IPRED"  "DV"     "NPDE"

For example, in your data set, “PRED” is there as “PRD”, you can alias
that

``` r
data <- rename(data, PRD = PRED)

try(dv_pred(data))
```

    ## Error : column PRED is required in the data set

``` r
pm_set_aliases(PRD = PRED)

dv_pred(data)
```

<img src="aliases_files/figure-gfm/unnamed-chunk-10-1.png" alt="" style="display: block; margin: auto;" />

But you can’t alias `WT`

``` r
try(pm_set_aliases(WEIGHT = WT))
```

    ## Error in pm_set_aliases(WEIGHT = WT) : 
    ##   only certain columns can be aliased; see `pm_show_canonical()`.

# View aliases

``` r
pm_aliases()
```

    ## • data TAFD --> TIME in pmplots
    ## • data PRD  --> PRED in pmplots
    ## • data TALD --> TAD  in pmplots

# Clear all aliases

``` r
pm_clear_aliases()
pm_aliases()
```

    ## [pmplots] no aliases were found.

# Show canonical names

``` r
pm_show_canonical()
```

    ##  [1] "CWRES"  "CWRESI" "RES"    "WRES"   "TIME"   "TAD"    "TAFD"   "PRED"  
    ##  [9] "IPRED"  "DV"     "NPDE"
