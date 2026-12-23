import array.uint64

/**
 * Maximum value that "should" exist in a list passed to UUInt64Array.
 * @type number
 */
var UINT64_MAX

/**
 * class UInt64Array represents an array of twos-complement 16-bit signed
 * integers in the platform byte order.
 *
 * @printable
 * @iterable
 * @serializable
 */
class UInt64Array {

  /**
   * - If n is a number, it creates a new UInt64Array that can hold up to n
   * number of elements, but with all the elements set to 0.
   * - If n is a list, it creates a new UInt64Array with its elements set to
   * the values in the list.
   *
   * @param {number|list} n
   * @constructor
   */
  UInt64Array(n) {}

  /**
   * Returns the number of items in the array.
   *
   * @returns number
   */
  length() {}

  /**
   * Returns the length of the array if it were to be converted to bytes.
   *
   * @returns number
   */
  bytes_length() {}

  /**
   * Returns the first item in the array or nil if the array is empty.
   *
   * @returns number?
   */
  first() {}

  /**
   * Returns the last item in the array or nil if the array is empty.
   *
   * @returns number?
   */
  last() {}

  /**
   * Adds the given _value_ to the end of the array.
   *
   * @param int value
   */
  append(value) {}

  /**
   * Returns the number at the specified index in the array. If index is
   * outside the boundary of the array indexes (0..(array.length() - 1)),
   * an exception is thrown.
   *
   * @param number index
   * @returns number
   */
  get(index) {}

  /**
   * Sets the value at the given index.
   *
   * @param number index
   * @param number value
   * @returns number
   */
  set(index, value) {}

  /**
   * Updates the content of the current array by appending all the contents
   * of _array_ to the end of the array in exact order.
   *
   * @param UInt64Array array
   */
  extend(array) {}

  /**
   * Returns a new array containing the elements in the original array
   * in reverse order.
   *
   * @returns [[array.UInt64Array]]
   */
  reverse() {}

  /**
   * Returns a new UInt64Array containing all items from the current array.
   * The new array is a shallow copy of the original array.
   *
   * @returns UInt64Array
   */
  clone() {}

  /**
   * Removes the last element in the array and returns the value of that item.
   *
   * @returns number?
   */
  pop() {}

  /**
   * Returns the array as a bytes object.
   *
   * @returns bytes
   */
  to_bytes() {}

  /**
   * Returns the elements of the array as a list of numbers.
   *
   * @returns list
   */
  to_list() {}

  /**
   * Returns a string representation of the array.
   *
   * @returns string
   */
  to_string() {}

}
