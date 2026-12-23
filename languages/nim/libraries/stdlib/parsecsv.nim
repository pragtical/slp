import std/parsecsv

## This module implements a simple high performance `CSV`:idx: (`comma separated value`:idx:) parser.
module parsecsv

  ## Returns number of the processed rows.
  proc processedRows*(self: var CsvParser): int

  ## Reads the next row; if `columns` > 0, it expects the row to have exactly this many columns. Returns false if the end of the file has been encountered else true.
  proc readRow*(self: var CsvParser, columns = 0): bool

  ## Closes the parser `self` and its associated input stream.
  proc close*(self: var CsvParser)

  ## Reads the first row and creates a look-up table for column numbers See also: * `rowEntry proc <#rowEntry,CsvParser,string>`_
  proc readHeaderRow*(self: var CsvParser)

  ## Accesses a specified `entry` from the current row.
  proc rowEntry*(self: var CsvParser, entry: string): var string
