## A packed array of 32-bit floating-point values.
class PackedFloat32Array:

  ## Appends an element at the end of the array (alias of `push_back`).
  func append(value: float) -> bool: pass

  ## Appends a `PackedFloat32Array` at the end of this array.
  func append_array(array: PackedFloat32Array) -> void: pass

  ## Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is not yet present in the array) using binary search. Optionally, a `before` specifier can be passed. If `false`, the returned index comes after all existing entries of the value in the array.
  func bsearch(value: float, before: bool = true) -> int: pass

  ## Clears the array. This is equivalent to using `resize` with a size of `0`.
  func clear() -> void: pass

  ## Returns the number of times an element is in the array.
  func count(value: float) -> int: pass

  ## Creates a copy of the array, and returns it.
  func duplicate() -> PackedFloat32Array: pass

  ## Removes the first occurrence of a value from the array and returns `true`. If the value does not exist in the array, nothing happens and `false` is returned. To remove an element by index, use `remove_at` instead.
  func erase(value: float) -> bool: pass

  ## Assigns the given value to all elements in the array. This can typically be used together with `resize` to create an array with a given size and initialized elements.
  func fill(value: float) -> void: pass

  ## Searches the array for a value and returns its index or `-1` if not found. Optionally, the initial search index can be passed.
  func find(value: float, from: int = 0) -> int: pass

  ## Returns the 32-bit float at the given `index` in the array. If `index` is out-of-bounds or negative, this method fails and returns `0.0`.
  func get(index: int) -> float: pass

  ## Returns `true` if the array contains `value`.
  func has(value: float) -> bool: pass

  ## Inserts a new element at a given position in the array. The position must be valid, or at the end of the array (`idx == size()`).
  func insert(at_index: int, value: float) -> int: pass

  ## Returns `true` if the array is empty.
  func is_empty() -> bool: pass

  ## Appends an element at the end of the array.
  func push_back(value: float) -> bool: pass

  ## Removes an element from the array by index. If `index` is out-of-bounds or negative, this method fails.
  func remove_at(index: int) -> void: pass

  ## Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array is shrunk, truncates the array to the new size. Calling `resize` once and assigning the new values is faster than adding new elements one by one.
  func resize(new_size: int) -> int: pass

  ## Reverses the order of the elements in the array.
  func reverse() -> void: pass

  ## Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the start index is considered relative to the end of the array.
  func rfind(value: float, from: int = -1) -> int: pass

  ## Changes the float at the given index.
  func set(index: int, value: float) -> void: pass

  ## Returns the number of elements in the array.
  func size() -> int: pass

  ## Returns the slice of the `PackedFloat32Array`, from `begin` (inclusive) to `end` (exclusive), as a new `PackedFloat32Array`.
  func slice(begin: int, end: int = 2147483647) -> PackedFloat32Array: pass

  ## Sorts the elements of the array in ascending order.
  func sort() -> void: pass

  ## Returns a copy of the data converted to a `PackedByteArray`, where each element has been encoded as 4 bytes.
  func to_byte_array() -> PackedByteArray: pass
