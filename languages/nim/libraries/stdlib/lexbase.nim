import std/lexbase

## This module implements a base object of a lexer with efficient buffer handling. Only at line endings checks are necessary if the buffer needs refilling.
module lexbase

  ## closes the base lexer. This closes `L`'s associated stream too.
  proc close*(L: var BaseLexer)

  ## Call this if you scanned over `'\c'` in the buffer; it returns the position to continue the scanning from. `pos` must be the position of the `'\c'`.
  proc handleCR*(L: var BaseLexer, pos: int): int

  ## Call this if you scanned over `'\L'` in the buffer; it returns the position to continue the scanning from. `pos` must be the position of the `'\L'`.
  proc handleLF*(L: var BaseLexer, pos: int): int

  ## Call this if a terminator character other than a new line is scanned at `pos`; it returns the position to continue the scanning from.
  proc handleRefillChar*(L: var BaseLexer, pos: int): int

  ## retrieves the current column.
  proc getColNumber*(L: BaseLexer, pos: int): int

  ## retrieves the current line.
  proc getCurrentLine*(L: BaseLexer, marker: bool = true): string
