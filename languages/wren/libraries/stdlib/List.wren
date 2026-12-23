// Mutable sequence with zero-based indices. Use add(item) to append and removeAt(index) to remove by position.
class List is Sequence {
  // Creates a new list with `size` elements, all set to `element`.
  // @return List
  static filled(size, element) {}

  // Creates a new empty list. Equivalent to `[]`.
  // @return List
  static new() {}

  // Appends `item` to the end of the list. Returns the added item.
  // @return Object
  add(item) {}

  // Appends each element of `other` in the same order to the end of the list. `other` must be an iterable.
  addAll(other) {}

  // Removes all elements from the list.
  // @return Null
  clear() {}

  // The number of elements in the list.
  // @return Num
  count {}

  // Returns the index of `value` in the list, if found. If not found, returns -1.
  // @return Num
  indexOf(value) {}

  // Inserts the `item` at `index` in the list.
  // @return Object
  insert(index, item) {}

  // Implements the [iterator protocol][] for iterating over the elements in the list.
  iterate(iterator) {}

  // Implements the [iterator protocol][] for iterating over the elements in the list.
  iteratorValue(iterator) {}

  // Removes the first value found in the list that matches the given `value`, using regular equality to compare them. All trailing elements are shifted up to fill in where the removed element was.
  remove(value) {}

  // Removes the element at `index`. If `index` is negative, it counts backwards from the end of the list where `-1` is the last element. All trailing elements are shifted up to fill in where the removed element was.
  // @return Object
  removeAt(index) {}

  // Sort this list in place using the natural ordering of its elements.
  // @return Null
  sort() {}

  // Sort this list in place. The comparator receives two elements and returns true when the first should come before the second.
  // @return Null
  sort(comparer) {}

  // Swaps values inside the list around. Puts the value from `index0` in `index1`, and the value from `index1` at `index0` in the list.
  swap(index0, index1) {}
}
