## A packed array of `Color`s.
class PackedColorArray:

  ## Appends an element at the end of the array (alias of `push_back`).
  func append(value: Color) -> bool: pass

  ## Appends a `PackedColorArray` at the end of this array.
  func append_array(array: PackedColorArray) -> void: pass

  ## Finds the index of an existing value (or the insertion index that maintains sorting order, if the value is not yet present in the array) using binary search. Optionally, a `before` specifier can be passed. If `false`, the returned index comes after all existing entries of the value in the array.
  func bsearch(value: Color, before: bool = true) -> int: pass

  ## Clears the array. This is equivalent to using `resize` with a size of `0`.
  func clear() -> void: pass

  ## Returns the number of times an element is in the array.
  func count(value: Color) -> int: pass

  ## Creates a copy of the array, and returns it.
  func duplicate() -> PackedColorArray: pass

  ## Removes the first occurrence of a value from the array and returns `true`. If the value does not exist in the array, nothing happens and `false` is returned. To remove an element by index, use `remove_at` instead.
  func erase(value: Color) -> bool: pass

  ## Assigns the given value to all elements in the array. This can typically be used together with `resize` to create an array with a given size and initialized elements.
  func fill(value: Color) -> void: pass

  ## Searches the array for a value and returns its index or `-1` if not found. Optionally, the initial search index can be passed.
  func find(value: Color, from: int = 0) -> int: pass

  ## Returns the `Color` at the given `index` in the array. If `index` is out-of-bounds or negative, this method fails and returns `Color(0, 0, 0, 1)`.
  func get(index: int) -> Color: pass

  ## Returns `true` if the array contains `value`.
  func has(value: Color) -> bool: pass

  ## Inserts a new element at a given position in the array. The position must be valid, or at the end of the array (`idx == size()`).
  func insert(at_index: int, value: Color) -> int: pass

  ## Returns `true` if the array is empty.
  func is_empty() -> bool: pass

  ## Appends a value to the array.
  func push_back(value: Color) -> bool: pass

  ## Removes an element from the array by index. If `index` is out-of-bounds or negative, this method fails.
  func remove_at(index: int) -> void: pass

  ## Sets the size of the array. If the array is grown, reserves elements at the end of the array. If the array is shrunk, truncates the array to the new size. Calling `resize` once and assigning the new values is faster than adding new elements one by one.
  func resize(new_size: int) -> int: pass

  ## Reverses the order of the elements in the array.
  func reverse() -> void: pass

  ## Searches the array in reverse order. Optionally, a start search index can be passed. If negative, the start index is considered relative to the end of the array.
  func rfind(value: Color, from: int = -1) -> int: pass

  ## Changes the `Color` at the given index.
  func set(index: int, value: Color) -> void: pass

  ## Returns the number of elements in the array.
  func size() -> int: pass

  ## Returns the slice of the `PackedColorArray`, from `begin` (inclusive) to `end` (exclusive), as a new `PackedColorArray`.
  func slice(begin: int, end: int = 2147483647) -> PackedColorArray: pass

  ## Sorts the elements of the array in ascending order.
  func sort() -> void: pass

  ## Returns a `PackedByteArray` with each color encoded as bytes.
  func to_byte_array() -> PackedByteArray: pass
