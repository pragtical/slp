import set

/**
 * The Set class provides some methods that allow you to compose sets like
 * you would with mathematical operations.
 *
 * @printable
 * @serializable
 * @iterable
 * @numeric
 */
class Set {

  /**
   * Creates a new Set object from a list or dictionary or an empty Set object
   * when no argument is passed.
   *
   * @param {list|dict|nil} items
   * @constructor
   */
  Set(items) {}

  /**
   * Returns a new set containing elements which are in either or both of this
   * set and the given set.
   *
   * @param [[set.Set]] other
   * @returns [[set.Set]]
   */
  union(other) {}

  /**
   * Returns a new set containing elements in both this set and the given set.
   *
   * @param [[set.Set]] other
   * @returns [[set.Set]]
   */
  intersect(other) {}

  /**
   * Returns a new set containing elements in this set but not in the given set.
   *
   * @param [[set.Set]] other
   * @returns [[set.Set]]
   */
  difference(other) {}

  /**
   * Returns a new set containing elements which are in either this set or
   * the given set, but not in both.
   *
   * @param [[set.Set]] other
   * @returns [[set.Set]]
   */
  symetric_difference(other) {}

  /**
   * Returns a boolean indicating if this set has no elements in common with
   * the given set.
   *
   * @param [[set.Set]] other
   * @returns bool
   */
  is_disjoint(other) {}

  /**
   * Returns a boolean indicating if all elements of this set are in the given set.
   *
   * @param [[set.Set]] other
   * @returns bool
   */
  is_subset(other) {}

  /**
   * Returns a boolean indicating if all elements of the given set are in this set.
   *
   * @param [[set.Set]] other
   * @returns bool
   */
  is_superset(other) {}

  /**
   * Returns a boolean value indicating whether this set is an empty set or not.
   *
   * @returns bool
   */
  is_empty() {}

  /**
   * Returns a boolean asserting whether an element is present with the
   * given value in the Set or not.
   *
   * @param any value
   * @returns bool
   */
  contains(value) {}

  /**
   * Returns the number of values in the Set object.
   *
   * @returns number
   */
  length() {}

  /**
   * Removes all elements from the Set object.
   *
   * @returns bool
   */
  clear() {}

  /**
   * Removes the element associated to the `value` and returns a boolean
   * asserting whether an element was successfully removed or not. Once an
   * element is removed, calling `set.contains(value)` will return false
   * afterwards.
   *
   * @param any value
   * @returns any
   */
  remove(value) {}

  /**
   * Inserts a new element with the specified value in to the Set object, if
   * there isn't an element with the same value already in the Set.
   *
   * @param any value
   * @returns bool
   */
  add(value) {}

  /**
   * Returns a new Set which is an exact replica of the current Set.
   *
   * @returns [[set.Set]]
   */
  clone() {}

  /**
   * Calls function `callback` once for each value present in the Set, in
   * insertion order.
   *
   * @param function callback
   */
  each(callback) {}

  /**
   * Returns a string that represents the current Set.
   *
   * @returns string
   */
  to_string() {}

  /**
   * Returns the current Set as a list of elements.
   *
   * @returns list
   */
  to_list() {}

}

/**
 * Default export function for the [[set.Set]] class.
 *
 * @param {list|dict|nil} items
 * @returns [[set.Set]]
 * @default
 */
def set(items) {}
