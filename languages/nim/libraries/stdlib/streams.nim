import std/streams

## This module provides a stream interface and two implementations thereof: the `FileStream <#FileStream>`_ and the `StringStream <#StringStream>`_ which implement the stream interface for Nim file objects (`File`) and strings.
module streams

  ## Flushes the buffers that the stream `s` might use.
  proc flush*(s: Stream)

  ## Closes the stream `s`.
  proc close*(s: Stream)

  ## Checks if more data can be read from `s`. Returns ``true`` if all data has been read.
  proc atEnd*(s: Stream): bool

  ## Sets the position `pos` of the stream `s`.
  proc setPosition*(s: Stream, pos: int)

  ## Retrieves the current position in the stream `s`.
  proc getPosition*(s: Stream): int

  ## Low level proc that reads data into an untyped `buffer` of `bufLen` size.
  proc readData*(s: Stream, buffer: pointer, bufLen: int): int

  ## Low level proc that reads data into a string ``buffer`` at ``slice``.
  proc readDataStr*(s: Stream, buffer: var string, slice: Slice[int]): int

  ## Low level proc that reads data into an untyped `buffer` of `bufLen` size without moving stream position.
  proc peekData*(s: Stream, buffer: pointer, bufLen: int): int

  ## Low level proc that writes an untyped `buffer` of `bufLen` size to the stream `s`.
  proc writeData*(s: Stream, buffer: pointer, bufLen: int)

  ## Generic write procedure. Writes `x` to the stream `s`. Implementation:
  proc write*(s: Stream, x: T)

  ## Writes the string `x` to the stream `s`. No length field or terminating zero is written.
  proc write*(s: Stream, x: string)

  ## Writes one or more strings to the the stream. No length fields or terminating zeros are written.
  proc write*(s: Stream, args: varargs[string, `$`])

  ## Writes one or more strings to the the stream `s` followed by a new line. No length field or terminating zero is written.
  proc writeLine*(s: Stream, args: varargs[string, `$`])

  ## Generic read procedure. Reads `result` from the stream `s`.
  proc read*(s: Stream, result: var T)

  ## Generic peek procedure. Peeks `result` from the stream `s`.
  proc peek*(s: Stream, result: var T)

  ## Reads a char from the stream `s`.
  proc readChar*(s: Stream): char

  ## Peeks a char from the stream `s`. Raises `IOError` if an error occurred. Returns '\\0' as an EOF marker.
  proc peekChar*(s: Stream): char

  ## Reads a bool from the stream `s`.
  proc readBool*(s: Stream): bool

  ## Peeks a bool from the stream `s`.
  proc peekBool*(s: Stream): bool

  ## Reads an int8 from the stream `s`. Raises `IOError` if an error occurred.
  proc readInt8*(s: Stream): int8

  ## Peeks an int8 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekInt8*(s: Stream): int8

  ## Reads an int16 from the stream `s`. Raises `IOError` if an error occurred.
  proc readInt16*(s: Stream): int16

  ## Peeks an int16 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekInt16*(s: Stream): int16

  ## Reads an int32 from the stream `s`. Raises `IOError` if an error occurred.
  proc readInt32*(s: Stream): int32

  ## Peeks an int32 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekInt32*(s: Stream): int32

  ## Reads an int64 from the stream `s`. Raises `IOError` if an error occurred.
  proc readInt64*(s: Stream): int64

  ## Peeks an int64 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekInt64*(s: Stream): int64

  ## Reads an uint8 from the stream `s`. Raises `IOError` if an error occurred.
  proc readUint8*(s: Stream): uint8

  ## Peeks an uint8 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekUint8*(s: Stream): uint8

  ## Reads an uint16 from the stream `s`. Raises `IOError` if an error occurred.
  proc readUint16*(s: Stream): uint16

  ## Peeks an uint16 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekUint16*(s: Stream): uint16

  ## Reads an uint32 from the stream `s`. Raises `IOError` if an error occurred.
  proc readUint32*(s: Stream): uint32

  ## Peeks an uint32 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekUint32*(s: Stream): uint32

  ## Reads an uint64 from the stream `s`. Raises `IOError` if an error occurred.
  proc readUint64*(s: Stream): uint64

  ## Peeks an uint64 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekUint64*(s: Stream): uint64

  ## Reads a float32 from the stream `s`. Raises `IOError` if an error occurred.
  proc readFloat32*(s: Stream): float32

  ## Peeks a float32 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekFloat32*(s: Stream): float32

  ## Reads a float64 from the stream `s`. Raises `IOError` if an error occurred.
  proc readFloat64*(s: Stream): float64

  ## Peeks a float64 from the stream `s`. Raises `IOError` if an error occurred.
  proc peekFloat64*(s: Stream): float64

  ## Reads a string of length `length` from the stream `s`. Raises `IOError` if an error occurred.
  proc readStr*(s: Stream, length: int, str: var string)

  ## Reads a string of length `length` from the stream `s`. Raises `IOError` if an error occurred.
  proc readStr*(s: Stream, length: int): string

  ## Peeks a string of length `length` from the stream `s`. Raises `IOError` if an error occurred.
  proc peekStr*(s: Stream, length: int, str: var string)

  ## Peeks a string of length `length` from the stream `s`. Raises `IOError` if an error occurred.
  proc peekStr*(s: Stream, length: int): string

  ## Reads a line of text from the stream `s` into `line`. `line` must not be ``nil``! May throw an IO exception.
  proc readLine*(s: Stream, line: var string): bool

  ## Peeks a line of text from the stream `s` into `line`. `line` must not be ``nil``! May throw an IO exception.
  proc peekLine*(s: Stream, line: var string): bool

  ## Reads a line from a stream `s`. Raises `IOError` if an error occurred.
  proc readLine*(s: Stream): string

  ## Peeks a line from a stream `s`. Raises `IOError` if an error occurred.
  proc peekLine*(s: Stream): string

  ## Iterates over every line in the stream. The iteration is based on ``readLine``.
  iterator lines*(s: Stream): string

  ## Creates a new stream from the file `f`.
  proc newFileStream*(f: File): owned FileStream
