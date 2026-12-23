## Provides methods for file reading and writing operations.
class FileAccess extends RefCounted:

  ## Closes the currently opened file and prevents subsequent read/write operations. Use `flush` to persist the data to disk without closing the file.
  func close() -> void: pass

  ## Creates a temporary file. This file will be freed when the returned `FileAccess` is freed.
  static func create_temp(mode_flags: int, prefix: String = "", extension: String = "", keep: bool = false) -> FileAccess: pass

  ## Returns `true` if the file cursor has already read past the end of the file.
  func eof_reached() -> bool: pass

  ## Returns `true` if the file exists in the given path.
  static func file_exists(path: String) -> bool: pass

  ## Writes the file's buffer to disk. Flushing is automatically performed when the file is closed. This means you don't need to call `flush` manually before closing a file. Still, calling `flush` can be used to ensure the data is safe even if the project crashes instead of being closed gracefully.
  func flush() -> void: pass

  ## Returns the next 8 bits from the file as an integer. This advances the file cursor by 1 byte. See `store_8` for details on what values can be stored and retrieved this way.
  func get_8() -> int: pass

  ## Returns the next 16 bits from the file as an integer. This advances the file cursor by 2 bytes. See `store_16` for details on what values can be stored and retrieved this way.
  func get_16() -> int: pass

  ## Returns the next 32 bits from the file as an integer. This advances the file cursor by 4 bytes. See `store_32` for details on what values can be stored and retrieved this way.
  func get_32() -> int: pass

  ## Returns the next 64 bits from the file as an integer. This advances the file cursor by 8 bytes. See `store_64` for details on what values can be stored and retrieved this way.
  func get_64() -> int: pass

  ## Returns the last time the `file` was accessed in Unix timestamp format, or `0` on error. This Unix timestamp can be converted to another format using the `Time` singleton.
  static func get_access_time(file: String) -> int: pass

  ## Returns the whole file as a `String`. Text is interpreted as being UTF-8 encoded. This ignores the file cursor and does not affect it.
  func get_as_text() -> String: pass

  ## Returns next `length` bytes of the file as a `PackedByteArray`. This advances the file cursor by `length` bytes.
  func get_buffer(length: int) -> PackedByteArray: pass

  ## Returns the next value of the file in CSV (Comma-Separated Values) format. You can pass a different delimiter `delim` to use other than the default `","` (comma). This delimiter must be one-character long, and cannot be a double quotation mark.
  func get_csv_line(delim: String = ",") -> PackedStringArray: pass

  ## Returns the next 64 bits from the file as a floating-point number. This advances the file cursor by 8 bytes.
  func get_double() -> float: pass

  ## Returns the last error that happened when trying to perform operations. Compare with the `ERR_FILE_*` constants from `Error`.
  func get_error() -> int: pass

  ## Reads the file extended attribute with name `attribute_name` as a byte array.
  static func get_extended_attribute(file: String, attribute_name: String) -> PackedByteArray: pass

  ## Reads the file extended attribute with name `attribute_name` as a UTF-8 encoded string.
  static func get_extended_attribute_string(file: String, attribute_name: String) -> String: pass

  ## Returns a list of file extended attributes.
  static func get_extended_attributes_list(file: String) -> PackedStringArray: pass

  ## Returns the whole `path` file contents as a `PackedByteArray` without any decoding.
  static func get_file_as_bytes(path: String) -> PackedByteArray: pass

  ## Returns the whole `path` file contents as a `String`. Text is interpreted as being UTF-8 encoded.
  static func get_file_as_string(path: String) -> String: pass

  ## Returns the next 32 bits from the file as a floating-point number. This advances the file cursor by 4 bytes.
  func get_float() -> float: pass

  ## Returns the next 16 bits from the file as a half-precision floating-point number. This advances the file cursor by 2 bytes.
  func get_half() -> float: pass

  ## Returns `true` if the hidden attribute is set on the file at the given path.
  static func get_hidden_attribute(file: String) -> bool: pass

  ## Returns the size of the file in bytes. For a pipe, returns the number of bytes available for reading from the pipe.
  func get_length() -> int: pass

  ## Returns the next line of the file as a `String`. The returned string doesn't include newline (`\n`) or carriage return (`\r`) characters, but does include any other leading or trailing whitespace. This advances the file cursor to after the newline character at the end of the line.
  func get_line() -> String: pass

  ## Returns an MD5 String representing the file at the given path or an empty `String` on failure.
  static func get_md5(path: String) -> String: pass

  ## Returns the last time the `file` was modified in Unix timestamp format, or `0` on error. This Unix timestamp can be converted to another format using the `Time` singleton.
  static func get_modified_time(file: String) -> int: pass

  ## Returns the result of the last `open` call in the current thread.
  static func get_open_error() -> int: pass

  ## Returns a `String` saved in Pascal format from the file, meaning that the length of the string is explicitly stored at the start. See `store_pascal_string`. This may include newline characters. The file cursor is advanced after the bytes read.
  func get_pascal_string() -> String: pass

  ## Returns the path as a `String` for the current open file.
  func get_path() -> String: pass

  ## Returns the absolute path as a `String` for the current open file.
  func get_path_absolute() -> String: pass

  ## Returns the file cursor's position in bytes from the beginning of the file. This is the file reading/writing cursor set by `seek` or `seek_end` and advanced by read/write operations.
  func get_position() -> int: pass

  ## Returns `true` if the read only attribute is set on the file at the given path.
  static func get_read_only_attribute(file: String) -> bool: pass

  ## Returns the next bits from the file as a floating-point number. This advances the file cursor by either 4 or 8 bytes, depending on the precision used by the Godot build that saved the file.
  func get_real() -> float: pass

  ## Returns an SHA-256 `String` representing the file at the given path or an empty `String` on failure.
  static func get_sha256(path: String) -> String: pass

  ## Returns the size of the file at the given path, in bytes, or `-1` on error.
  static func get_size(file: String) -> int: pass

  ## Returns the UNIX permissions of the file at the given path.
  static func get_unix_permissions(file: String) -> int: pass

  ## Returns the next `Variant` value from the file. If `allow_objects` is `true`, decoding objects is allowed. This advances the file cursor by the number of bytes read.
  func get_var(allow_objects: bool = false) -> Variant: pass

  ## Returns `true` if the file is currently opened.
  func is_open() -> bool: pass

  ## Creates a new `FileAccess` object and opens the file for writing or reading, depending on the flags.
  static func open(path: String, flags: int) -> FileAccess: pass

  ## Creates a new `FileAccess` object and opens a compressed file for reading or writing.
  static func open_compressed(path: String, mode_flags: int, compression_mode: int = 0) -> FileAccess: pass

  ## Creates a new `FileAccess` object and opens an encrypted file in write or read mode. You need to pass a binary key to encrypt/decrypt it.
  static func open_encrypted(path: String, mode_flags: int, key: PackedByteArray, iv: PackedByteArray = PackedByteArray()) -> FileAccess: pass

  ## Creates a new `FileAccess` object and opens an encrypted file in write or read mode. You need to pass a password to encrypt/decrypt it.
  static func open_encrypted_with_pass(path: String, mode_flags: int, pass: String) -> FileAccess: pass

  ## Removes file extended attribute with name `attribute_name`.
  static func remove_extended_attribute(file: String, attribute_name: String) -> int: pass

  ## Resizes the file to a specified length. The file must be open in a mode that permits writing. If the file is extended, NUL characters are appended. If the file is truncated, all data from the end file to the original length of the file is lost.
  func resize(length: int) -> int: pass

  ## Sets the file cursor to the specified position in bytes, from the beginning of the file. This changes the value returned by `get_position`.
  func seek(position: int) -> void: pass

  ## Sets the file cursor to the specified position in bytes, from the end of the file. This changes the value returned by `get_position`.
  func seek_end(position: int = 0) -> void: pass

  ## Writes file extended attribute with name `attribute_name` as a byte array.
  static func set_extended_attribute(file: String, attribute_name: String, data: PackedByteArray) -> int: pass

  ## Writes file extended attribute with name `attribute_name` as a UTF-8 encoded string.
  static func set_extended_attribute_string(file: String, attribute_name: String, data: String) -> int: pass

  ## Sets file hidden attribute.
  static func set_hidden_attribute(file: String, hidden: bool) -> int: pass

  ## Sets file read only attribute.
  static func set_read_only_attribute(file: String, ro: bool) -> int: pass

  ## Sets file UNIX permissions.
  static func set_unix_permissions(file: String, permissions: int) -> int: pass

  ## Stores an integer as 8 bits in the file. This advances the file cursor by 1 byte. Returns `true` if the operation is successful.
  func store_8(value: int) -> bool: pass

  ## Stores an integer as 16 bits in the file. This advances the file cursor by 2 bytes. Returns `true` if the operation is successful.
  func store_16(value: int) -> bool: pass

  ## Stores an integer as 32 bits in the file. This advances the file cursor by 4 bytes. Returns `true` if the operation is successful.
  func store_32(value: int) -> bool: pass

  ## Stores an integer as 64 bits in the file. This advances the file cursor by 8 bytes. Returns `true` if the operation is successful.
  func store_64(value: int) -> bool: pass

  ## Stores the given array of bytes in the file. This advances the file cursor by the number of bytes written. Returns `true` if the operation is successful.
  func store_buffer(buffer: PackedByteArray) -> bool: pass

  ## Stores the given `PackedStringArray` in the file as a line formatted in the CSV (Comma-Separated Values) format. You can pass a different delimiter `delim` to use other than the default `","` (comma). This delimiter must be one-character long.
  func store_csv_line(values: PackedStringArray, delim: String = ",") -> bool: pass

  ## Stores a floating-point number as 64 bits in the file. This advances the file cursor by 8 bytes. Returns `true` if the operation is successful.
  func store_double(value: float) -> bool: pass

  ## Stores a floating-point number as 32 bits in the file. This advances the file cursor by 4 bytes. Returns `true` if the operation is successful.
  func store_float(value: float) -> bool: pass

  ## Stores a half-precision floating-point number as 16 bits in the file. This advances the file cursor by 2 bytes. Returns `true` if the operation is successful.
  func store_half(value: float) -> bool: pass

  ## Stores `line` in the file followed by a newline character (`\n`), encoding the text as UTF-8. This advances the file cursor by the length of the line, after the newline character. The amount of bytes written depends on the UTF-8 encoded bytes, which may be different from `String.length` which counts the number of UTF-32 codepoints. Returns `true` if the operation is successful.
  func store_line(line: String) -> bool: pass

  ## Stores the given `String` as a line in the file in Pascal format (i.e. also store the length of the string). Text will be encoded as UTF-8. This advances the file cursor by the number of bytes written depending on the UTF-8 encoded bytes, which may be different from `String.length` which counts the number of UTF-32 codepoints. Returns `true` if the operation is successful.
  func store_pascal_string(string: String) -> bool: pass

  ## Stores a floating-point number in the file. This advances the file cursor by either 4 or 8 bytes, depending on the precision used by the current Godot build.
  func store_real(value: float) -> bool: pass

  ## Stores `string` in the file without a newline character (`\n`), encoding the text as UTF-8. This advances the file cursor by the length of the string in UTF-8 encoded bytes, which may be different from `String.length` which counts the number of UTF-32 codepoints. Returns `true` if the operation is successful.
  func store_string(string: String) -> bool: pass

  ## Stores any Variant value in the file. If `full_objects` is `true`, encoding objects is allowed (and can potentially include code). This advances the file cursor by the number of bytes written. Returns `true` if the operation is successful.
  func store_var(value: Variant, full_objects: bool = false) -> bool: pass

  ## If `true`, the file is read with big-endian [url=https://en.wikipedia.org/wiki/Endianness]endianness[/url]. If `false`, the file is read with little-endian endianness. If in doubt, leave this to `false` as most files are written with little-endian endianness.
  var big_endian: bool

  ## Opens the file for read operations. The file cursor is positioned at the beginning of the file.
  const READ = 1

  ## Opens the file for write operations. If the file exists, it is truncated to zero length and its contents are cleared. Otherwise, it is created.
  const WRITE = 2

  ## Opens the file for read and write operations. Does not truncate the file. The file cursor is positioned at the beginning of the file.
  const READ_WRITE = 3

  ## Opens the file for read and write operations. If the file exists, it is truncated to zero length and its contents are cleared. Otherwise, it is created. The file cursor is positioned at the beginning of the file.
  const WRITE_READ = 7

  ## Uses the [url=https://fastlz.org/]FastLZ[/url] compression method.
  const COMPRESSION_FASTLZ = 0

  ## Uses the [url=https://en.wikipedia.org/wiki/DEFLATE]DEFLATE[/url] compression method.
  const COMPRESSION_DEFLATE = 1

  ## Uses the [url=https://facebook.github.io/zstd/]Zstandard[/url] compression method.
  const COMPRESSION_ZSTD = 2

  ## Uses the [url=https://www.gzip.org/]gzip[/url] compression method.
  const COMPRESSION_GZIP = 3

  ## Uses the [url=https://github.com/google/brotli]brotli[/url] compression method (only decompression is supported).
  const COMPRESSION_BROTLI = 4

  ## Read for owner bit.
  const UNIX_READ_OWNER = 256

  ## Write for owner bit.
  const UNIX_WRITE_OWNER = 128

  ## Execute for owner bit.
  const UNIX_EXECUTE_OWNER = 64

  ## Read for group bit.
  const UNIX_READ_GROUP = 32

  ## Write for group bit.
  const UNIX_WRITE_GROUP = 16

  ## Execute for group bit.
  const UNIX_EXECUTE_GROUP = 8

  ## Read for other bit.
  const UNIX_READ_OTHER = 4

  ## Write for other bit.
  const UNIX_WRITE_OTHER = 2

  ## Execute for other bit.
  const UNIX_EXECUTE_OTHER = 1

  ## Set user id on execution bit.
  const UNIX_SET_USER_ID = 2048

  ## Set group id on execution bit.
  const UNIX_SET_GROUP_ID = 1024

  ## Restricted deletion (sticky) bit.
  const UNIX_RESTRICTED_DELETE = 512
