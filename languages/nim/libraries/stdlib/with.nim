import std/with

## This module implements the `with` macro for easy function chaining. See https://github.com/nim-lang/RFCs/issues/193 and https://github.com/nim-lang/RFCs/issues/192 for details leading to this particular design.
module with

  ## This macro provides `chaining`:idx: of function calls. It does so by patching every call in `calls` to use `arg` as the first argument.
  macro with*(arg: typed; calls: varargs[untyped]): untyped
