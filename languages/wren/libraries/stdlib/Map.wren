// Associate keys with values. Use containsKey(key) to distinguish a missing key from a stored null.
class Map is Sequence {
  // Creates a new empty map. Equivalent to `{}`.
  // @return Map
  static new() {}

  // Removes all entries from the map.
  clear() {}

  // Returns `true` if the map contains `key` or `false` otherwise.
  // @return Bool
  containsKey(key) {}

  // The number of entries in the map.
  // @return Num
  count {}

  // A Sequence that can be used to iterate over the keys in the map. Note that iteration order is undefined. All keys will be iterated over, but may be in any order, and may even change between invocations of Wren.
  // @return Sequence
  keys {}

  // Removes `key` and the value associated with it from the map. Returns the value.
  remove(key) {}

  // A Sequence that can be used to iterate over the values in the map. Note that iteration order is undefined. All values will be iterated over, but may be in any order, and may even change between invocations of Wren.
  // @return Sequence
  values {}

  // Implements the [iterator protocol][] for iterating over the keys and values of a map at the same time.
  iterate(iterator) {}

  // Implements the [iterator protocol][] for iterating over the keys and values of a map at the same time.
  iteratorValue(iterator) {}
}
