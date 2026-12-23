## A packed array of `Vector4`s.
class PackedVector4Array:

  ## Appends an element at the end of the array (alias of `push_back`).
  func append(value: Vector4) -> bool: pass

  ## Appends a `PackedVector4Array` at the end of this array.
  func append_array(array: PackedVector4Array) -> void: pass

  ## Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is not yet present in the array) using binary search. Optionally, a `before` specifier can be passed. If `false`, the returned index comes after all existing entries of the value in the array.
  func bsearch(value: Vector4, before: bool = true) -> int: pass

  ## Clears the array. This is equivalent to using `resize` with a size of `0`.
  func clear() -> void: pass

  ## Returns the number of times an element is in the array.
  func count(value: Vector4) -> int: pass

  ## Creates a copy of the array, and returns it.
  func duplicate() -> PackedVector4Array: pass

  ## Removes the first occurrence of a value from the array and returns `true`. If the value does not exist in the array, nothing happens and `false` is returned. To remove an element by index, use `remove_at` instead.
  func erase(value: Vector4) -> bool: pass

  ## Assigns the given value to all elements in the array. This can typically be used together with `resize` to create an array with a given size and initialized elements.
  func fill(value: Vector4) -> void: pass

  ## Searches the array for a value and returns its index or `-1` if not found. Optionally, the initial search index can be passed.
  func find(value: Vector4, from: int = 0) -> int: pass

  ## Returns the `Vector4` at the given `index` in the array. If `index` is out-of-bounds or negative, this method fails and returns `Vector4(0, 0, 0, 0)`.
  func get(index: int) -> Vector4: pass

  ## Returns `true` if the array contains `value`.
  func has(value: Vector4) -> bool: pass

  ## Inserts a new element at a given position in the array. The position must be valid, or at the end of the array (`idx == size()`).
  func insert(at_index: int, value: Vector4) -> int: pass

  ## Returns `true` if the array is empty.
  func is_empty() -> bool: pass

  ## Inserts a `Vector4` at the end.
  func push_back(value: Vector4) -> bool: pass

  ## Removes an element from the array by index. If `index` is out-of-bounds or negative, this method fails.
  func remove_at(index: int) -> void: pass

  ## Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array is shrunk, truncates the array to the new size. Calling `resize` once and assigning the new values is faster than adding new elements one by one.
  func resize(new_size: int) -> int: pass

  ## Reverses the order of the elements in the array.
  func reverse() -> void: pass

  ## Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the start index is considered relative to the end of the array.
  func rfind(value: Vector4, from: int = -1) -> int: pass

  ## Changes the `Vector4` at the given index.
  func set(index: int, value: Vector4) -> void: pass

  ## Returns the number of elements in the array.
  func size() -> int: pass

  ## Returns the slice of the `PackedVector4Array`, from `begin` (inclusive) to `end` (exclusive), as a new `PackedVector4Array`.
  func slice(begin: int, end: int = 2147483647) -> PackedVector4Array: pass

  ## Sorts the elements of the array in ascending order.
  func sort() -> void: pass

  ## Returns a `PackedByteArray` with each vector encoded as bytes.
  func to_byte_array() -> PackedByteArray: pass
