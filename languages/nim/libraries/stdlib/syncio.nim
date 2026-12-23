import std/syncio

## This module implements various synchronized I/O operations.
module syncio
  ## Reads `len` bytes into the buffer pointed to by `buffer`. Returns the actual number of bytes that have been read which may be less than `len` (if not as many bytes are remaining), but not greater.
  proc readBuffer*(f: File, buffer: pointer, len: Natural): int

  ## Reads up to `a.len` bytes into the buffer `a`. Returns the actual number of bytes that have been read which may be less than `a.len` (if not as many bytes are remaining), but not greater.
  proc readChars*(f: File, a: var openArray[char]): int
  ## Reads up to `a.len` bytes into the buffer `a`. Returns the actual number of bytes that have been read which may be less than `a.len` (if not as many bytes are remaining), but not greater.
  proc readChars*(f: File, a: var openArray[char], start, len: Natural): int

  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, c: cstring)
  ## Writes the bytes of buffer pointed to by the parameter `buffer` to the file `f`. Returns the number of actual written bytes, which may be less than `len` in case of an error.
  proc writeBuffer*(f: File, buffer: pointer, len: Natural): int
  ## Writes the bytes of `a[start..start+len-1]` to the file `f`. Returns the number of actual written bytes, which may be less than `len` in case of an error.
  proc writeBytes*(f: File, a: openArray[int8|uint8], start, len: Natural): int
  ## Writes the bytes of `a[start..start+len-1]` to the file `f`. Returns the number of actual written bytes, which may be less than `len` in case of an error.
  proc writeChars*(f: File, a: openArray[char], start, len: Natural): int
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, s: string)

  ## Reads a single character from the stream `f`. Should not be used in performance sensitive code.
  proc readChar*(f: File): char

  ## Returns the file handle of the file `f`. This is only useful for platform specific programming. Note that on Windows this doesn't return the Windows-specific handle, but the C library's notion of a handle, whatever that means. Use `getOsFileHandle` instead.
  proc getFileHandle*(f: File): FileHandle

  ## Returns the OS file handle of the file `f`. This is only useful for platform specific programming.
  proc getOsFileHandle*(f: File): FileHandle
  ## Reads a line of text from the file `f`. May throw an IO exception. A line of text may be delimited by `LF` or `CRLF`. The newline character(s) are not part of the returned string.
  proc readLine*(f: File, line: var string): bool

  ## Reads a line of text from the file `f`. May throw an IO exception. A line of text may be delimited by `LF` or `CRLF`. The newline character(s) are not part of the returned string.
  proc readLine*(f: File): string
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, i: int)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, i: BiggestInt)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, b: bool)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, r: float32)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, r: BiggestFloat)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, c: char)
  ## Writes a value to the file `f`. May throw an IO exception.
  proc write*(f: File, a: varargs[string, `$`])

  ## Returns true if `f` is at the end.
  proc endOfFile*(f: File): bool

  ## Reads all data from the stream `file`.
  proc readAll*(file: File): string
  ## Writes the values `x` to `f` and then writes "\\n". May throw an IO exception.
  proc writeLine*(f: File, x: varargs[Ty, `$`])
  ## Reopens the file `f` with given `filename` and `mode`. This is often used to redirect the `stdin`, `stdout` or `stderr` file variables.
  proc reopen*(f: File, filename: string, mode: FileMode = fmRead): bool

  ## Sets the position of the file pointer that is used for read/write operations. The file's first byte has the index zero.
  proc setFilePos*(f: File, pos: int64, relativeTo: FileSeekPos = fspSet)

  ## Retrieves the current position of the file pointer that is used to read from the file `f`. The file's first byte has the index zero.
  proc getFilePos*(f: File): int64

  ## Retrieves the file size (in bytes) of `f`.
  proc getFileSize*(f: File): int64

  ## Configures `stdin`, `stdout` and `stderr` to be unbuffered.
  proc setStdIoUnbuffered*()

  ## Opens a file named `filename` for reading, calls `readAll <#readAll,File>`_ and closes the file afterwards. Returns the string. Raises an IO exception in case of an error. If you need to call this inside a compile time macro you can use `staticRead <system.html#staticRead,string>`_.
  proc readFile*(filename: string): string

  ## Opens a file named `filename` for writing. Then writes the `content` completely to the file and closes the file afterwards. Raises an IO exception in case of an error.
  proc writeFile*(filename, content: string)

  ## Opens a file named `filename` for writing. Then writes the `content` completely to the file and closes the file afterwards. Raises an IO exception in case of an error.
  proc writeFile*(filename: string, content: openArray[byte])

  ## Reads `n` lines from the file named `filename`. Raises an IO exception in case of an error. Raises EOF if file does not contain at least `n` lines. Available at compile time. A line of text may be delimited by `LF` or `CRLF`. The newline character(s) are not part of the returned strings.
  proc readLines*(filename: string, n: Natural): seq[string]
  ## Reads `n` lines from the file named `filename`. Raises an IO exception in case of an error. Raises EOF if file does not contain at least `n` lines. Available at compile time. A line of text may be delimited by `LF` or `CRLF`. The newline character(s) are not part of the returned strings.
  template readLines*(filename: string): seq[

  ## Iterates over any line in the file named `filename`.
  iterator lines*(filename: string): string

  ## Iterates over any line in the file `f`.
  iterator lines*(f: File): string
