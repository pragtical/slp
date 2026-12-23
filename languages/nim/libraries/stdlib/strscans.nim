import std/strscans

## This module contains a `scanf`:idx: macro that can be used for extracting substrings from an input string. This is often easier than regular expressions. Some examples as an appetizer:
module strscans

  ## See top level documentation of this module about how ``scanf`` works.
  macro scanf*(input: string; pattern: static[string]; results: varargs[typed]): bool

  ## Works identically as scanf, but instead of predeclaring variables it returns a tuple. Tuple is started with a bool which indicates if the scan was successful followed by the requested data. If using a user defined matcher, provide the types in order they appear after pattern: `line.scanTuple("${yourMatcher()}", int)`
  macro scanTuple*(input: untyped; pattern: static[string]; matcherTypes: varargs[untyped]): untyped

  ## Used in scanp for the matching of atoms (usually chars). EOF is matched as ``'\0'``.
  template atom*(input: string; idx: int; c: char): bool
  ## Used in scanp for the matching of atoms (usually chars). EOF is matched as ``'\0'``.
  template atom*(input: string; idx: int; s: set[char]): bool
  ## Report whether the scanner can consume another character at this position.
  template hasNxt*(input: string; idx: int): bool
  ## Check whether the current pattern matched before committing the scanned fields.
  template success*(x: int): bool
  ## Advance the pattern scanner by the indicated number of input units.
  template nxt*(input: string; idx: int; step: int = 1)

  ## See top level documentation of this module about how ``scanp`` works.
  macro scanp*(input, idx: typed; pattern: varargs[untyped]): bool
