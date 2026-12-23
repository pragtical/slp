import std/outparams

## `outParamsAt` macro for easy writing code that works with both 2.0 and 1.x.
module outparams

  ## Use this macro to annotate `out` parameters in a portable way.
  macro outParamsAt*(positions: static openArray[int]; n: untyped): untyped
