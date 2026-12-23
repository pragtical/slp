## A built-in data structure that holds a sequence of elements.
class Array:

  ## Calls the given `Callable` on each element in the array and returns `true` if the `Callable` returns `true` for all elements in the array. If the `Callable` returns `false` for one array element or more, this method returns `false`.
  func all(callable: Callable) -> bool: pass

  ## Calls the given `Callable` on each element in the array and returns `true` if the `Callable` returns `true` for one or more elements in the array. If the `Callable` returns `false` for all elements in the array, this method returns `false`.
  func any(callable: Callable) -> bool: pass

  ## Appends `value` at the end of the array (alias of `push_back`).
  func append(value: Variant) -> void: pass

  ## Appends another `array` at the end of this array.
  func append_array(array: Array) -> void: pass

  ## Assigns elements of another `array` into the array. Resizes the array to match `array`. Performs type conversions if the array is typed.
  func assign(array: Array) -> void: pass

  ## Returns the last element of the array. If the array is empty, fails and returns `null`. See also `front`.
  func back() -> Variant: pass

  ## Returns the index of `value` in the sorted array. If it cannot be found, returns where `value` should be inserted to keep the array sorted. The algorithm used is [url=https://en.wikipedia.org/wiki/Binary_search_algorithm]binary search[/url].
  func bsearch(value: Variant, before: bool = true) -> int: pass

  ## Returns the index of `value` in the sorted array. If it cannot be found, returns where `value` should be inserted to keep the array sorted (using `func` for the comparisons). The algorithm used is [url=https://en.wikipedia.org/wiki/Binary_search_algorithm]binary search[/url].
  func bsearch_custom(value: Variant, func: Callable, before: bool = true) -> int: pass

  ## Removes all elements from the array. This is equivalent to using `resize` with a size of `0`.
  func clear() -> void: pass

  ## Returns the number of times an element is in the array.
  func count(value: Variant) -> int: pass

  ## Returns a new copy of the array.
  func duplicate(deep: bool = false) -> Array: pass

  ## Duplicates this array, deeply, like `duplicate` when passing `true`, with extra control over how subresources are handled.
  func duplicate_deep(deep_subresources_mode: int = 1) -> Array: pass

  ## Finds and removes the first occurrence of `value` from the array. If `value` does not exist in the array, nothing happens. To remove an element by index, use `remove_at` instead.
  func erase(value: Variant) -> void: pass

  ## Assigns the given `value` to all elements in the array.
  func fill(value: Variant) -> void: pass

  ## Calls the given `Callable` on each element in the array and returns a new, filtered `Array`.
  func filter(callable: Callable) -> Array: pass

  ## Returns the index of the first occurrence of `what` in this array, or `-1` if there are none. The search's start can be specified with `from`, continuing to the end of the array.
  func find(what: Variant, from: int = 0) -> int: pass

  ## Returns the index of the first element in the array that causes `callable` to return `true`, or `-1` if there are none. The search's start can be specified with `from`, continuing to the end of the array.
  func find_custom(callable: Callable, from: int = 0) -> int: pass

  ## Returns the first element of the array. If the array is empty, fails and returns `null`. See also `back`.
  func front() -> Variant: pass

  ## Returns the element at the given `index` in the array. If `index` is out-of-bounds or negative, this method fails and returns `null`.
  func get(index: int) -> Variant: pass

  ## Returns the built-in `Variant` type of the typed array as a `Variant.Type` constant. If the array is not typed, returns `TYPE_NIL`. See also `is_typed`.
  func get_typed_builtin() -> int: pass

  ## Returns the built-in class name of the typed array, if the built-in `Variant` type `TYPE_OBJECT`. Otherwise, returns an empty `StringName`. See also `is_typed` and `Object.get_class`.
  func get_typed_class_name() -> StringName: pass

  ## Returns the `Script` instance associated with this typed array, or `null` if it does not exist. See also `is_typed`.
  func get_typed_script() -> Variant: pass

  ## Returns `true` if the array contains the given `value`.
  func has(value: Variant) -> bool: pass

  ## Returns a hashed 32-bit integer value representing the array and its contents.
  func hash() -> int: pass

  ## Inserts a new element (`value`) at a given index (`position`) in the array. `position` should be between `0` and the array's `size`. If negative, `position` is considered relative to the end of the array.
  func insert(position: int, value: Variant) -> int: pass

  ## Returns `true` if the array is empty (`[]`). See also `size`.
  func is_empty() -> bool: pass

  ## Returns `true` if the array is read-only. See `make_read_only`.
  func is_read_only() -> bool: pass

  ## Returns `true` if this array is typed the same as the given `array`. See also `is_typed`.
  func is_same_typed(array: Array) -> bool: pass

  ## Returns `true` if the array is typed. Typed arrays can only contain elements of a specific type, as defined by the typed array constructor. The methods of a typed array are still expected to return a generic `Variant`.
  func is_typed() -> bool: pass

  ## Makes the array read-only. The array's elements cannot be overridden with different values, and their order cannot change. Does not apply to nested elements, such as dictionaries.
  func make_read_only() -> void: pass

  ## Calls the given `Callable` for each element in the array and returns a new array filled with values returned by the `callable`.
  func map(callable: Callable) -> Array: pass

  ## Returns the maximum value contained in the array, if all elements can be compared. Otherwise, returns `null`. See also `min`.
  func max() -> Variant: pass

  ## Returns the minimum value contained in the array, if all elements can be compared. Otherwise, returns `null`. See also `max`.
  func min() -> Variant: pass

  ## Returns a random element from the array. Generates an error and returns `null` if the array is empty.
  func pick_random() -> Variant: pass

  ## Removes and returns the element of the array at index `position`. If negative, `position` is considered relative to the end of the array. Returns `null` if the array is empty. If `position` is out of bounds, an error message is also generated.
  func pop_at(position: int) -> Variant: pass

  ## Removes and returns the last element of the array. Returns `null` if the array is empty, without generating an error. See also `pop_front`.
  func pop_back() -> Variant: pass

  ## Removes and returns the first element of the array. Returns `null` if the array is empty, without generating an error. See also `pop_back`.
  func pop_front() -> Variant: pass

  ## Appends an element at the end of the array. See also `push_front`.
  func push_back(value: Variant) -> void: pass

  ## Adds an element at the beginning of the array. See also `push_back`.
  func push_front(value: Variant) -> void: pass

  ## Calls the given `Callable` for each element in array, accumulates the result in `accum`, then returns it.
  func reduce(callable: Callable, accum: Variant = null) -> Variant: pass

  ## Removes the element from the array at the given index (`position`). If the index is out of bounds, this method fails. If the index is negative, `position` is considered relative to the end of the array.
  func remove_at(position: int) -> void: pass

  ## Sets the array's number of elements to `size`. If `size` is smaller than the array's current size, the elements at the end are removed. If `size` is greater, new default elements (usually `null`) are added, depending on the array's type.
  func resize(size: int) -> int: pass

  ## Reverses the order of all elements in the array.
  func reverse() -> void: pass

  ## Returns the index of the last occurrence of `what` in this array, or `-1` if there are none. The search's start can be specified with `from`, continuing to the beginning of the array. This method is the reverse of `find`.
  func rfind(what: Variant, from: int = -1) -> int: pass

  ## Returns the index of the last element of the array that causes `callable` to return `true`, or `-1` if there are none. The search's start can be specified with `from`, continuing to the beginning of the array. This method is the reverse of `find_custom`.
  func rfind_custom(callable: Callable, from: int = -1) -> int: pass

  ## Sets the value of the element at the given `index` to the given `value`. This will not change the size of the array, it only changes the value at an index already in the array. This is the same as using the `[]` operator (`array`index` = value`).
  func set(index: int, value: Variant) -> void: pass

  ## Shuffles all elements of the array in a random order.
  func shuffle() -> void: pass

  ## Returns the number of elements in the array. Empty arrays (`[]`) always return `0`. See also `is_empty`.
  func size() -> int: pass

  ## Returns a new `Array` containing this array's elements, from index `begin` (inclusive) to `end` (exclusive), every `step` elements.
  func slice(begin: int, end: int = 2147483647, step: int = 1, deep: bool = false) -> Array: pass

  ## Sorts the array in ascending order. The final order is dependent on the "less than" (`<`) comparison between elements.
  func sort() -> void: pass

  ## Sorts the array using a custom `Callable`.
  func sort_custom(func: Callable) -> void: pass
