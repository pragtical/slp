import std/parseopt

## This module provides the standard Nim command line parser. It supports one convenience iterator over all command line options and some lower-level features.
module parseopt

  ## Parses the next token.
  proc next*(p: var OptParser)

  ## Retrieves a sequence of the arguments that have not been parsed yet.
  proc remainingArgs*(p: OptParser): seq[string]
  ## Convenience iterator for iterating over the given `OptParser<#OptParser>`_.
  iterator getopt*(p: var OptParser): tuple[kind: CmdLineKind, key,
