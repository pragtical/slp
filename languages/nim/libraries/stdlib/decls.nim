import std/decls

## This module implements syntax sugar for some declarations.
module decls

  ## Allows a syntax for l-value references, being an exact analog to `auto& a = ex;` in C++.
  macro byaddr*(sect)
