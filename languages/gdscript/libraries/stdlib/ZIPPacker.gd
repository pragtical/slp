## Allows the creation of ZIP files.
class ZIPPacker extends RefCounted:

  ## Adds directory to the archive. If `modified_time` is set to `0`, current system time is used.
  func add_directory(path: String, permissions: int = 493, modified_time: int = 0) -> int: pass

  ## Closes the underlying resources used by this instance.
  func close() -> int: pass

  ## Stops writing to a file within the archive.
  func close_file() -> int: pass

  ## Opens a zip file for writing at the given path using the specified write mode.
  func open(path: String, append: int = 0) -> int: pass

  ## Starts writing to a file within the archive. Only one file can be written at the same time. If `modified_time` is set to `0`, current system time is used.
  func open_file(path: String, zip64: bool = false, permissions: int = 420, modified_time: int = 0) -> int: pass

  ## Starts writing to a file within the archive. Only one file can be written at the same time. If `modified_time` is set to `0`, current system time is used.
  func start_file(path: String, permissions: int = 420, modified_time: int = 0) -> int: pass

  ## Write the given `data` to the file.
  func write_file(data: PackedByteArray) -> int: pass

  ## The compression level used when `start_file` is called. Use `ZIPPacker.CompressionLevel` as a reference.
  var compression_level: int

  ## Create a new zip archive at the given path.
  const APPEND_CREATE = 0

  ## Append a new zip archive to the end of the already existing file at the given path.
  const APPEND_CREATEAFTER = 1

  ## Add new files to the existing zip archive at the given path.
  const APPEND_ADDINZIP = 2

  ## Start a file with the default Deflate compression level (`6`). This is a good compromise between speed and file size.
  const COMPRESSION_DEFAULT = -1

  ## Start a file with no compression. This is also known as the "Store" compression mode and is the fastest method of packing files inside a ZIP archive. Consider using this mode for files that are already compressed (such as JPEG, PNG, MP3, or Ogg Vorbis files).
  const COMPRESSION_NONE = 0

  ## Start a file with the fastest Deflate compression level (`1`). This is fast to compress, but results in larger file sizes than `COMPRESSION_DEFAULT`. Decompression speed is generally unaffected by the chosen compression level.
  const COMPRESSION_FAST = 1

  ## Start a file with the best Deflate compression level (`9`). This is slow to compress, but results in smaller file sizes than `COMPRESSION_DEFAULT`. Decompression speed is generally unaffected by the chosen compression level.
  const COMPRESSION_BEST = 9
