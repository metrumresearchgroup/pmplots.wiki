#' ---
#' output: github_document
#' title: Proposal for aliasing canonical names in pmplots
#' ---
#'

#+ message = FALSE
library(dplyr)
library(pmplots)
library(yspec)

#+ setup, include=FALSE
knitr::opts_chunk$set(fig.width = 5, fig.height = 4, message = FALSE)
theme_set(theme_bw() + theme(legend.position = "top"))
#+

#' # Overview
#'
#' A proposal for allowing users to alias certain canonical names in
#' pmplots. The aliases apply only to this set of names that are assumed
#' by different functions.
#'
#' For example, `dv_time()` expects columns named `DV` and `TIME`, in the
#' data set. If you are using `TAFD` instead of `TIME`, the alias would allow
#' you to call `dv_time()` and `pmplots` would use `data[["TAFD"]]` for the
#' independent variable.
#'
#' The following examples show how you can establish aliases to these canonical
#' names. The axis labels will be handled through another mechanism (the
#' `yspec` object). When you set up an alias from `TAFD` to `TIME` and use the
#' spec to label the axis, it will look at the `TAFD` spot in the spec for the
#' title. More to come on that.
#'

data <- pmplots_data_obs()

#+ echo = FALSE
data <- mutate(data, TAFD = NULL)
data <- rename(data, TAFD = TIME, TALD = TAD)
#+

#' # Current behavior
#'
#'
#' When the user's data set contains `TAFD` but not `TIME`, certain plots
#' fail with no workaroud besides changing the data.
#'
exists("TIME", data)
exists("TAD", data)

try(npde_panel(data))
try(npde_tad(data))

#' # Proposed behavior
#'
#' The user will be able to set aliases to these canonical names
#'
pm_set_aliases(TAFD = TIME, TALD = TAD)

#'
#' The specification follows `tidyselect` rename syntax (`new = old` or
#' `alias = canonical name`).
#'
#' With these aliases, whenever pmplots is expecting `TIME` it will use
#' `TAFD` instead.
#'
#' Now, `npde_panel()` works without `TIME` in the data set
#'

#+ fig.height = 7
npde_panel(data)

#+ fig.height = 4
npde_tad(data)

#' # Limits
#'
#' This would only apply to certain canonical names
pm_show_canonical()


#' For example, in your data set, "PRED" is there as "PRD", you
#' can alias that
data <- rename(data, PRD = PRED)

try(dv_pred(data))

pm_set_aliases(PRD = PRED)

dv_pred(data)

#' But you can't alias `WT`
#'
#'
try(pm_set_aliases(WEIGHT = WT))

#' # View aliases
#'
#+ message = TRUE
pm_aliases()


#' # Clear all aliases
#+ message = TRUE
pm_clear_aliases()
pm_aliases()

#' # Show canonical names
pm_show_canonical()
