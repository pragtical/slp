## Allows reading the content of a ZIP file.
class ZIPReader extends RefCounted:

  ## Closes the underlying resources used by this instance.
  func close() -> int: pass

  ## Returns `true` if the file exists in the loaded zip archive.
  func file_exists(path: String, case_sensitive: bool = true) -> bool: pass

  ## Returns the compression level of the file in the loaded zip archive. Returns `-1` if the file doesn't exist or any other error occurs. Must be called after `open`.
  func get_compression_level(path: String, case_sensitive: bool = true) -> int: pass

  ## Returns the list of names of all files in the loaded archive.
  func get_files() -> PackedStringArray: pass

  ## Opens the zip archive at the given `path` and reads its file index.
  func open(path: String) -> int: pass

  ## Loads the whole content of a file in the loaded zip archive into memory and returns it.
  func read_file(path: String, case_sensitive: bool = true) -> PackedByteArray: pass
