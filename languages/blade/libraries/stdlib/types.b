import types

/**
 * Returns the name of the type of value
 *
 * @note method implemented as part of core language features
 *
 * @param any value
 * @returns string
 */
def of(value) {}

/**
 * Returns true if the value is a character and digit,
 * otherwise returns false.
 *
 * @param char value
 * @returns bool
 */
def digit(value) {}

/**
 * Returns true if the value is a character and alphabetic,
 * otherwise returns false.
 *
 * @param char value
 * @returns bool
 */
def alpha(value) {}

/**
 * Returns true if the value is an integer or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def int(value) {}

/**
 * Returns true if the value is a boolean or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def bool(value) {}

/**
 * Returns true if the value is a number or false otherwise.
 *
 * @note this method also returns true for integers.
 *
 * @param any value
 * @returns bool
 */
def number(value) {}

/**
 * Returns true if the value is a single character or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def char(value) {}

/**
 * Returns true if the value is a string or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def string(value) {}

/**
 * Returns true if the value is a bytes or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def bytes(value) {}

/**
 * Returns true if the value is a list or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def list(value) {}

/**
 * Returns true if the value is a dictionary or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def dict(value) {}

/**
 * Returns true if the value is an object or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def object(value) {}

/**
 * Returns true if the value is a function or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def function(value) {}

/**
 * Returns true if the value is a class or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def is_a_class(value) {}

/**
 * Returns true if the value is a file or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def file(value) {}

/**
 * Returns true if the value is an iterable or false otherwise.
 *
 * @param any value
 * @returns bool
 */
def iterable(value) {}

/**
 * Returns true if the value is a callable function or class and false
 * otherwise.
 *
 * @param any value
 * @returns bool
 */
def callable(value) {}

/**
 * Returns true if the value is an instance the given class, false
 * otherwise.
 *
 * @param any value
 * @param class type
 * @returns bool
 */
def instance(value, type) {}

/**
 * The Convert class handles conversion from one type to another
 */
class Convert {

  /**
   * Import `types` and use `instance.Convert(value)`.
   * @param any value
   * @constructor
   */
  Convert(value) {}

  /**
   * Converts the value into an integer.
   *
   * @note classes may override the return value by declaring a `to_int()` function.
   * @returns bool
   */
  to_int() {}

  /**
   * Converts the value into a number.
   *
   * @note classes may override the return value by declaring a `to_number()` function.
   * @returns bool
   */
  to_number() {}

  /**
   * Converts the value into a string.
   *
   * @note classes may override the return value by declaring a `to_string()` function.
   * @returns bool
   */
  to_string() {}

  /**
   * Converts the value into a boolean.
   *
   * @note classes may override the return value by declaring a `to_bool()` function.
   * @returns bool
   */
  to_bool() {}

  /**
   * Converts the value into a list.
   *
   * @note classes may override the return value by declaring a `to_list()` function.
   * @returns bool
   */
  to_list() {}

  /**
   * Converts the value value into a dictionary.
   *
   * @note classes may override the return value by declaring a `to_dict()` function.
   * @returns bool
   */
  to_dict() {}

}
