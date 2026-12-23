import std/asyncfile

## This module implements asynchronous file reading and writing.
module asyncfile

  ## Retrieves the specified file's size.
  proc getFileSize*(f: AsyncFile): int64

  ## Creates `AsyncFile` with a previously opened file descriptor `fd`.
  proc newAsyncFile*(fd: AsyncFD): AsyncFile

  ## Opens a file specified by the path in `filename` using the specified FileMode `mode` asynchronously.
  proc openAsync*(filename: string, mode = fmRead): AsyncFile

  ## Read `size` bytes from the specified file asynchronously starting at the current position of the file pointer.
  proc readBuffer*(f: AsyncFile, buf: pointer, size: int): Future[int]

  ## Read `size` bytes from the specified file asynchronously starting at the current position of the file pointer. `size` should be greater than zero.
  proc read*(f: AsyncFile, size: int): Future[string]

  ## Reads a single line from the specified file asynchronously.
  proc readLine*(f: AsyncFile): Future[string]

  ## Retrieves the current position of the file pointer that is used to read from the specified file. The file's first byte has the index zero.
  proc getFilePos*(f: AsyncFile): int64

  ## Sets the position of the file pointer that is used for read/write operations. The file's first byte has the index zero.
  proc setFilePos*(f: AsyncFile, pos: int64)

  ## Reads all data from the specified file.
  proc readAll*(f: AsyncFile): Future[string]

  ## Writes `size` bytes from `buf` to the file specified asynchronously.
  proc writeBuffer*(f: AsyncFile, buf: pointer, size: int): Future[void]

  ## Writes `data` to the file specified asynchronously.
  proc write*(f: AsyncFile, data: string): Future[void]

  ## Set a file length.
  proc setFileSize*(f: AsyncFile, length: int64)

  ## Closes the file specified.
  proc close*(f: AsyncFile)

  ## Reads data from the specified future stream until it is completed. The data which is read is written to the file immediately and freed from memory.
  proc writeFromStream*(f: AsyncFile, fs: FutureStream[string])

  ## Writes data to the specified future stream as the file is read.
  proc readToStream*(f: AsyncFile, fs: FutureStream[string])
