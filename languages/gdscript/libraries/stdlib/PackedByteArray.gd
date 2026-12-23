## A packed array of bytes.
class PackedByteArray:

  ## Appends an element at the end of the array (alias of `push_back`).
  func append(value: int) -> bool: pass

  ## Appends a `PackedByteArray` at the end of this array.
  func append_array(array: PackedByteArray) -> void: pass

  ## Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is not yet present in the array) using binary search. Optionally, a `before` specifier can be passed. If `false`, the returned index comes after all existing entries of the value in the array.
  func bsearch(value: int, before: bool = true) -> int: pass

  ## Swaps the byte order of `count` 16-bit segments of the array starting at `offset`. Swap is done in-place. If `count` is less than zero, all segments to the end of array are processed, if processed data size is not a multiple of 2, the byte after the last processed 16-bit segment is not modified.
  func bswap16(offset: int = 0, count: int = -1) -> void: pass

  ## Swaps the byte order of `count` 32-bit segments of the array starting at `offset`. Swap is done in-place. If `count` is less than zero, all segments to the end of array are processed, if processed data size is not a multiple of 4, bytes after the last processed 32-bit segment are not modified.
  func bswap32(offset: int = 0, count: int = -1) -> void: pass

  ## Swaps the byte order of `count` 64-bit segments of the array starting at `offset`. Swap is done in-place. If `count` is less than zero, all segments to the end of array are processed, if processed data size is not a multiple of 8, bytes after the last processed 64-bit segment are not modified.
  func bswap64(offset: int = 0, count: int = -1) -> void: pass

  ## Clears the array. This is equivalent to using `resize` with a size of `0`.
  func clear() -> void: pass

  ## Returns a new `PackedByteArray` with the data compressed. Set the compression mode using one of `FileAccess.CompressionMode`'s constants.
  func compress(compression_mode: int = 0) -> PackedByteArray: pass

  ## Returns the number of times an element is in the array.
  func count(value: int) -> int: pass

  ## Decodes a 64-bit floating-point number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0.0` if a valid number can't be decoded.
  func decode_double(byte_offset: int) -> float: pass

  ## Decodes a 32-bit floating-point number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0.0` if a valid number can't be decoded.
  func decode_float(byte_offset: int) -> float: pass

  ## Decodes a 16-bit floating-point number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0.0` if a valid number can't be decoded.
  func decode_half(byte_offset: int) -> float: pass

  ## Decodes a 8-bit signed integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_s8(byte_offset: int) -> int: pass

  ## Decodes a 16-bit signed integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_s16(byte_offset: int) -> int: pass

  ## Decodes a 32-bit signed integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_s32(byte_offset: int) -> int: pass

  ## Decodes a 64-bit signed integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_s64(byte_offset: int) -> int: pass

  ## Decodes a 8-bit unsigned integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_u8(byte_offset: int) -> int: pass

  ## Decodes a 16-bit unsigned integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_u16(byte_offset: int) -> int: pass

  ## Decodes a 32-bit unsigned integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_u32(byte_offset: int) -> int: pass

  ## Decodes a 64-bit unsigned integer number from the bytes starting at `byte_offset`. Fails if the byte count is insufficient. Returns `0` if a valid number can't be decoded.
  func decode_u64(byte_offset: int) -> int: pass

  ## Decodes a `Variant` from the bytes starting at `byte_offset`. Returns `null` if a valid variant can't be decoded or the value is `Object`-derived and `allow_objects` is `false`.
  func decode_var(byte_offset: int, allow_objects: bool = false) -> Variant: pass

  ## Decodes a size of a `Variant` from the bytes starting at `byte_offset`. Requires at least 4 bytes of data starting at the offset, otherwise fails.
  func decode_var_size(byte_offset: int, allow_objects: bool = false) -> int: pass

  ## Returns a new `PackedByteArray` with the data decompressed. Set `buffer_size` to the size of the uncompressed data. Set the compression mode using one of `FileAccess.CompressionMode`'s constants.
  func decompress(buffer_size: int, compression_mode: int = 0) -> PackedByteArray: pass

  ## Returns a new `PackedByteArray` with the data decompressed. Set the compression mode using one of `FileAccess.CompressionMode`'s constants. This method only accepts brotli, gzip, and deflate compression modes.
  func decompress_dynamic(max_output_size: int, compression_mode: int = 0) -> PackedByteArray: pass

  ## Creates a copy of the array, and returns it.
  func duplicate() -> PackedByteArray: pass

  ## Encodes a 64-bit floating-point number as bytes at the index of `byte_offset` bytes. The array must have at least 8 bytes of allocated space, starting at the offset.
  func encode_double(byte_offset: int, value: float) -> void: pass

  ## Encodes a 32-bit floating-point number as bytes at the index of `byte_offset` bytes. The array must have at least 4 bytes of space, starting at the offset.
  func encode_float(byte_offset: int, value: float) -> void: pass

  ## Encodes a 16-bit floating-point number as bytes at the index of `byte_offset` bytes. The array must have at least 2 bytes of space, starting at the offset.
  func encode_half(byte_offset: int, value: float) -> void: pass

  ## Encodes a 8-bit signed integer number (signed byte) at the index of `byte_offset` bytes. The array must have at least 1 byte of space, starting at the offset.
  func encode_s8(byte_offset: int, value: int) -> void: pass

  ## Encodes a 16-bit signed integer number as bytes at the index of `byte_offset` bytes. The array must have at least 2 bytes of space, starting at the offset.
  func encode_s16(byte_offset: int, value: int) -> void: pass

  ## Encodes a 32-bit signed integer number as bytes at the index of `byte_offset` bytes. The array must have at least 4 bytes of space, starting at the offset.
  func encode_s32(byte_offset: int, value: int) -> void: pass

  ## Encodes a 64-bit signed integer number as bytes at the index of `byte_offset` bytes. The array must have at least 8 bytes of space, starting at the offset.
  func encode_s64(byte_offset: int, value: int) -> void: pass

  ## Encodes a 8-bit unsigned integer number (byte) at the index of `byte_offset` bytes. The array must have at least 1 byte of space, starting at the offset.
  func encode_u8(byte_offset: int, value: int) -> void: pass

  ## Encodes a 16-bit unsigned integer number as bytes at the index of `byte_offset` bytes. The array must have at least 2 bytes of space, starting at the offset.
  func encode_u16(byte_offset: int, value: int) -> void: pass

  ## Encodes a 32-bit unsigned integer number as bytes at the index of `byte_offset` bytes. The array must have at least 4 bytes of space, starting at the offset.
  func encode_u32(byte_offset: int, value: int) -> void: pass

  ## Encodes a 64-bit unsigned integer number as bytes at the index of `byte_offset` bytes. The array must have at least 8 bytes of space, starting at the offset.
  func encode_u64(byte_offset: int, value: int) -> void: pass

  ## Encodes a `Variant` at the index of `byte_offset` bytes. A sufficient space must be allocated, depending on the encoded variant's size. If `allow_objects` is `false`, `Object`-derived values are not permitted and will instead be serialized as ID-only. Returns the length of the encoded data in bytes.
  func encode_var(byte_offset: int, value: Variant, allow_objects: bool = false) -> int: pass

  ## Removes the first occurrence of a value from the array and returns `true`. If the value does not exist in the array, nothing happens and `false` is returned. To remove an element by index, use `remove_at` instead.
  func erase(value: int) -> bool: pass

  ## Assigns the given value to all elements in the array. This can typically be used together with `resize` to create an array with a given size and initialized elements.
  func fill(value: int) -> void: pass

  ## Searches the array for a value and returns its index or `-1` if not found. Optionally, the initial search index can be passed.
  func find(value: int, from: int = 0) -> int: pass

  ## Returns the byte at the given `index` in the array. If `index` is out-of-bounds or negative, this method fails and returns `0`.
  func get(index: int) -> int: pass

  ## Converts ASCII/Latin-1 encoded array to `String`. Fast alternative to `get_string_from_utf8` if the content is ASCII/Latin-1 only. Unlike the UTF-8 function this function maps every byte to a character in the array. Multibyte sequences will not be interpreted correctly. For parsing user input always use `get_string_from_utf8`. This is the inverse of `String.to_ascii_buffer`.
  func get_string_from_ascii() -> String: pass

  ## Converts system multibyte code page encoded array to `String`. If conversion fails, empty string is returned. This is the inverse of `String.to_multibyte_char_buffer`.
  func get_string_from_multibyte_char(encoding: String = "") -> String: pass

  ## Converts UTF-8 encoded array to `String`. Slower than `get_string_from_ascii` but supports UTF-8 encoded data. Use this function if you are unsure about the source of the data. For user input this function should always be preferred. Returns empty string if source array is not valid UTF-8 string. This is the inverse of `String.to_utf8_buffer`.
  func get_string_from_utf8() -> String: pass

  ## Converts UTF-16 encoded array to `String`. If the BOM is missing, little-endianness is assumed. Returns empty string if source array is not valid UTF-16 string. This is the inverse of `String.to_utf16_buffer`.
  func get_string_from_utf16() -> String: pass

  ## Converts UTF-32 encoded array to `String`. Returns empty string if source array is not valid UTF-32 string. This is the inverse of `String.to_utf32_buffer`.
  func get_string_from_utf32() -> String: pass

  ## Converts wide character (`wchar_t`, UTF-16 on Windows, UTF-32 on other platforms) encoded array to `String`. Returns empty string if source array is not valid wide string. This is the inverse of `String.to_wchar_buffer`.
  func get_string_from_wchar() -> String: pass

  ## Returns `true` if the array contains `value`.
  func has(value: int) -> bool: pass

  ## Returns `true` if a valid `Variant` value can be decoded at the `byte_offset`. Returns `false` otherwise or when the value is `Object`-derived and `allow_objects` is `false`.
  func has_encoded_var(byte_offset: int, allow_objects: bool = false) -> bool: pass

  ## Returns a hexadecimal representation of this array as a `String`.
  func hex_encode() -> String: pass

  ## Inserts a new element at a given position in the array. The position must be valid, or at the end of the array (`idx == size()`).
  func insert(at_index: int, value: int) -> int: pass

  ## Returns `true` if the array is empty.
  func is_empty() -> bool: pass

  ## Appends an element at the end of the array.
  func push_back(value: int) -> bool: pass

  ## Removes an element from the array by index. If `index` is out-of-bounds or negative, this method fails.
  func remove_at(index: int) -> void: pass

  ## Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array is shrunk, truncates the array to the new size. Calling `resize` once and assigning the new values is faster than adding new elements one by one.
  func resize(new_size: int) -> int: pass

  ## Reverses the order of the elements in the array.
  func reverse() -> void: pass

  ## Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the start index is considered relative to the end of the array.
  func rfind(value: int, from: int = -1) -> int: pass

  ## Changes the byte at the given index.
  func set(index: int, value: int) -> void: pass

  ## Returns the number of elements in the array.
  func size() -> int: pass

  ## Returns the slice of the `PackedByteArray`, from `begin` (inclusive) to `end` (exclusive), as a new `PackedByteArray`.
  func slice(begin: int, end: int = 2147483647) -> PackedByteArray: pass

  ## Sorts the elements of the array in ascending order.
  func sort() -> void: pass

  ## Returns a copy of the data converted to a `PackedColorArray`, where each block of 16 bytes has been converted to a `Color` variant.
  func to_color_array() -> PackedColorArray: pass

  ## Returns a copy of the data converted to a `PackedFloat32Array`, where each block of 4 bytes has been converted to a 32-bit float (C++ [code skip-lint]float[/code]).
  func to_float32_array() -> PackedFloat32Array: pass

  ## Returns a copy of the data converted to a `PackedFloat64Array`, where each block of 8 bytes has been converted to a 64-bit float (C++ `double`, Godot `float`).
  func to_float64_array() -> PackedFloat64Array: pass

  ## Returns a copy of the data converted to a `PackedInt32Array`, where each block of 4 bytes has been converted to a signed 32-bit integer (C++ `int32_t`).
  func to_int32_array() -> PackedInt32Array: pass

  ## Returns a copy of the data converted to a `PackedInt64Array`, where each block of 8 bytes has been converted to a signed 64-bit integer (C++ `int64_t`, Godot `int`).
  func to_int64_array() -> PackedInt64Array: pass

  ## Returns a copy of the data converted to a `PackedVector2Array`, where each block of 8 bytes or 16 bytes (32-bit or 64-bit) has been converted to a `Vector2` variant.
  func to_vector2_array() -> PackedVector2Array: pass

  ## Returns a copy of the data converted to a `PackedVector3Array`, where each block of 12 or 24 bytes (32-bit or 64-bit) has been converted to a `Vector3` variant.
  func to_vector3_array() -> PackedVector3Array: pass

  ## Returns a copy of the data converted to a `PackedVector4Array`, where each block of 16 or 32 bytes (32-bit or 64-bit) has been converted to a `Vector4` variant.
  func to_vector4_array() -> PackedVector4Array: pass
