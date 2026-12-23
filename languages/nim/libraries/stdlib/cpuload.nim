import std/cpuload

## This module implements a helper for a thread pool to determine whether creating a thread is a good idea.
module cpuload
  ## Inspect CPU utilization to decide whether the thread pool should grow, shrink or stay at its current size.
  proc advice*(s: var ThreadPoolState): ThreadPoolAdvice
