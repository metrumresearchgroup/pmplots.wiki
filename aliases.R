#' ---
#' output: github_document
#' title: Proposal for aliasing canonical names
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

set_aliases(TIME = "TAFD", TAD = "TALD")
#'
#' We can decide if the new name should be on the left or the right.
#'
#' With these aliases, whenever pmplots is expecting `TIME` it will use
#' `TAFD` instead.
#'

#+ fig.height = 7
npde_panel(data)

#+ fig.height = 5
npde_tad(data)

#' # Limits
#'
#' This would only apply to certain canonical names
unlist(unname(pmplots:::pm_axis_data$col))


#' For example, in your data set, "PRED" is there as "PREDICTED", you
#' can alias that
data <- rename(data, PREDICTED = PRED)

try(dv_pred(data))

set_aliases(PRED = "PREDICTED")

dv_pred(data)

#' But you can't alias `WT`
#'
#'
try(set_aliases(WT = "WEIGHT"))
