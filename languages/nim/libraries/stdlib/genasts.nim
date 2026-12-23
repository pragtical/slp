import std/genasts

## This module implements AST generation using captured variables for macros.
module genasts

  ## Accepts a list of captured variables `a=b` or `a` and a block and returns the AST that represents it. Local `{.inject.}` symbols (e.g. procs) are captured unless `kDirtyTemplate in options`.
  macro genAstOpt*(options: static set[GenAstOpt], args: varargs[untyped]): untyped

  ## Convenience wrapper around `genAstOpt`.
  template genAst*(args: varargs[untyped]): untyped
