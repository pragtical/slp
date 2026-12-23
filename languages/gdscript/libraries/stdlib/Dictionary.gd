## A built-in data structure that holds key-value pairs.
class Dictionary:

  ## Assigns elements of another `dictionary` into the dictionary. Resizes the dictionary to match `dictionary`. Performs type conversions if the dictionary is typed.
  func assign(dictionary: Dictionary) -> void: pass

  ## Clears the dictionary, removing all entries from it.
  func clear() -> void: pass

  ## Returns a new copy of the dictionary.
  func duplicate(deep: bool = false) -> Dictionary: pass

  ## Duplicates this dictionary, deeply, like `duplicate` when passing `true`, with extra control over how subresources are handled.
  func duplicate_deep(deep_subresources_mode: int = 1) -> Dictionary: pass

  ## Removes the dictionary entry by key, if it exists. Returns `true` if the given `key` existed in the dictionary, otherwise `false`.
  func erase(key: Variant) -> bool: pass

  ## Finds and returns the first key whose associated value is equal to `value`, or `null` if it is not found.
  func find_key(value: Variant) -> Variant: pass

  ## Returns the corresponding value for the given `key` in the dictionary. If the `key` does not exist, returns `default`, or `null` if the parameter is omitted.
  func get(key: Variant, default: Variant = null) -> Variant: pass

  ## Gets a value and ensures the key is set. If the `key` exists in the dictionary, this behaves like `get`. Otherwise, the `default` value is inserted into the dictionary and returned.
  func get_or_add(key: Variant, default: Variant = null) -> Variant: pass

  ## Returns the built-in `Variant` type of the typed dictionary's keys as a `Variant.Type` constant. If the keys are not typed, returns `TYPE_NIL`. See also `is_typed_key`.
  func get_typed_key_builtin() -> int: pass

  ## Returns the built-in class name of the typed dictionary's keys, if the built-in `Variant` type is `TYPE_OBJECT`. Otherwise, returns an empty `StringName`. See also `is_typed_key` and `Object.get_class`.
  func get_typed_key_class_name() -> StringName: pass

  ## Returns the `Script` instance associated with this typed dictionary's keys, or `null` if it does not exist. See also `is_typed_key`.
  func get_typed_key_script() -> Variant: pass

  ## Returns the built-in `Variant` type of the typed dictionary's values as a `Variant.Type` constant. If the values are not typed, returns `TYPE_NIL`. See also `is_typed_value`.
  func get_typed_value_builtin() -> int: pass

  ## Returns the built-in class name of the typed dictionary's values, if the built-in `Variant` type is `TYPE_OBJECT`. Otherwise, returns an empty `StringName`. See also `is_typed_value` and `Object.get_class`.
  func get_typed_value_class_name() -> StringName: pass

  ## Returns the `Script` instance associated with this typed dictionary's values, or `null` if it does not exist. See also `is_typed_value`.
  func get_typed_value_script() -> Variant: pass

  ## Returns `true` if the dictionary contains an entry with the given `key`.
  func has(key: Variant) -> bool: pass

  ## Returns `true` if the dictionary contains all keys in the given `keys` array.
  func has_all(keys: Array) -> bool: pass

  ## Returns a hashed 32-bit integer value representing the dictionary contents.
  func hash() -> int: pass

  ## Returns `true` if the dictionary is empty (its size is `0`). See also `size`.
  func is_empty() -> bool: pass

  ## Returns `true` if the dictionary is read-only. See `make_read_only`. Dictionaries are automatically read-only if declared with `const` keyword.
  func is_read_only() -> bool: pass

  ## Returns `true` if the dictionary is typed the same as `dictionary`.
  func is_same_typed(dictionary: Dictionary) -> bool: pass

  ## Returns `true` if the dictionary's keys are typed the same as `dictionary`'s keys.
  func is_same_typed_key(dictionary: Dictionary) -> bool: pass

  ## Returns `true` if the dictionary's values are typed the same as `dictionary`'s values.
  func is_same_typed_value(dictionary: Dictionary) -> bool: pass

  ## Returns `true` if the dictionary is typed. Typed dictionaries can only store keys/values of their associated type and provide type safety for the `[]` operator. Methods of typed dictionary still return `Variant`.
  func is_typed() -> bool: pass

  ## Returns `true` if the dictionary's keys are typed.
  func is_typed_key() -> bool: pass

  ## Returns `true` if the dictionary's values are typed.
  func is_typed_value() -> bool: pass

  ## Returns the list of keys in the dictionary.
  func keys() -> Array: pass

  ## Makes the dictionary read-only, i.e. disables modification of the dictionary's contents. Does not apply to nested content, e.g. content of nested dictionaries.
  func make_read_only() -> void: pass

  ## Adds entries from `dictionary` to this dictionary. By default, duplicate keys are not copied over, unless `overwrite` is `true`.
  func merge(dictionary: Dictionary, overwrite: bool = false) -> void: pass

  ## Returns a copy of this dictionary merged with the other `dictionary`. By default, duplicate keys are not copied over, unless `overwrite` is `true`. See also `merge`.
  func merged(dictionary: Dictionary, overwrite: bool = false) -> Dictionary: pass

  ## Returns `true` if the two dictionaries contain the same keys and values, inner `Dictionary` and `Array` keys and values are compared recursively.
  func recursive_equal(dictionary: Dictionary, recursion_count: int) -> bool: pass

  ## Sets the value of the element at the given `key` to the given `value`. Returns `true` if the value is set successfully. Fails and returns `false` if the dictionary is read-only, or if `key` and `value` don't match the dictionary's types. This is the same as using the `[]` operator (`dict`key` = value`).
  func set(key: Variant, value: Variant) -> bool: pass

  ## Returns the number of entries in the dictionary. Empty dictionaries (`{ }`) always return `0`. See also `is_empty`.
  func size() -> int: pass

  ## Sorts the dictionary in ascending order, by key. The final order is dependent on the "less than" (`<`) comparison between keys.
  func sort() -> void: pass

  ## Returns the list of values in this dictionary.
  func values() -> Array: pass
