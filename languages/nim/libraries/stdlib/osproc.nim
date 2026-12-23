import std/osproc

## This module implements an advanced facility for executing OS processes and process communication.
module osproc
  ## Executes `command` and returns its error code.
  proc execCmd*(command: string): int

  ## When the process has finished executing, cleanup related handles.
  proc close*(p: Process)

  ## Suspends the process `p`.
  proc suspend*(p: Process)

  ## Resumes the process `p`.
  proc resume*(p: Process)

  ## Stop the process `p`.
  proc terminate*(p: Process)

  ## Kill the process `p`.
  proc kill*(p: Process)

  ## Returns true if the process `p` is still running. Returns immediately.
  proc running*(p: Process): bool

  ## Returns `p`'s process ID.
  proc processID*(p: Process): int
  ## Waits for the process to finish and returns `p`'s error code.
  proc waitForExit*(p: Process, timeout: int = -1): int

  ## Return `-1` if the process is still running. Otherwise the process' exit code.
  proc peekExitCode*(p: Process): int

  ## Returns ``p``'s input stream for writing to.
  proc inputStream*(p: Process): Stream

  ## Returns ``p``'s output stream for reading from.
  proc outputStream*(p: Process): Stream

  ## Returns ``p``'s error stream for reading from.
  proc errorStream*(p: Process): Stream

  ## Returns ``p``'s output stream for reading from.
  proc peekableOutputStream*(p: Process): Stream

  ## Returns ``p``'s error stream for reading from.
  proc peekableErrorStream*(p: Process): Stream
  ## Returns `p`'s input file handle for writing to.
  proc inputHandle*(p: Process): FileHandle
  ## Returns `p`'s output file handle for reading from.
  proc outputHandle*(p: Process): FileHandle
  ## Returns `p`'s error file handle for reading from.
  proc errorHandle*(p: Process): FileHandle

  ## Returns the number of the processors/cores the machine has. Returns 0 if it cannot be detected. It is implemented just calling `cpuinfo.countProcessors`.
  proc countProcessors*(): int

  ## Convenience iterator for working with `startProcess` to read data from a background process.
  iterator lines*(p: Process, keepNewLines = false): string
  ## Convenience function for working with `startProcess` to read data from a background process.
  proc readLines*(p: Process): (seq[string], int)
