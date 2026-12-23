import std/sugar

## This module implements nice syntactic sugar based on Nim's macro system.
module sugar

  ## Dumps the content of an expression, useful for debugging. It accepts any expression and prints a textual representation of the tree representing the expression - as it would appear in source code - together with the value of the expression.
  macro dump*(x: untyped): untyped

  ## Returns the content of a statement or expression `x` after semantic analysis, useful for debugging.
  macro dumpToString*(x: untyped): string

  ## Useful when creating a closure in a loop to capture some local loop variables by their current iteration values.
  macro capture*(locals: varargs[typed], body: untyped): untyped

  ## Comprehension for seqs/sets/tables.
  macro collect*(init, body: untyped): untyped

  ## Same as `collect` but without an `init` parameter.
  macro collect*(body: untyped): untyped
