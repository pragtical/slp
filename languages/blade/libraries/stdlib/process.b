import process

/**
 * The number of CPU cores available on the current device.
 * @type number
 */
var cpu_count

/**
 * The PagedValue object allows the sharing of single value/state between
 * processes and the main application or one another.
 *
 * PagedValue supports the following types:
 *
 * - Boolean
 * - Number
 * - String
 * - List
 * - Dictionary
 *
 * @note Lists and Dictionaries cannot be nested in a PagedValue.
 */
class PagedValue {

  /**
   * Import `process` and use `instance.PagedValue(executable, private)`.
   * @param bool? executable
   * @param bool? private
   * @constructor
   */
  PagedValue(executable, private) {}

  /**
   * Locks the PagedValue and disallows updating the value.
   */
  lock() {}

  /**
   * Unlocks the PagedValue to allow for updating the value.
   */
  unlock() {}

  /**
   * Returns `true` if the PagedValue is locked for updating or `false` otherwise.
   *
   * @returns boolean
   * @note a PagedValue is locked if in an invalid state.
   */
  is_locked() {}

  /**
   * Sets the value of the PagedValue to the given value. It returns the number of
   * bytes written or `false` if the PagedValue is in an invalid state.
   *
   * @param boolean|number|string|list|dictionary value
   * @returns number | boolean
   */
  set(value) {}

  /**
   * Locks the PagedValue for writing then sets the value to the given value and unlocks it.
   * It returns the number of bytes written or `false` if the PagedValue is in an invalid state.
   *
   * @param boolean|number|string|list|dictionary value
   * @returns number | boolean
   */
  locked_set(value) {}

  /**
   * Returns the value stored in the PagedValue or `nil` if no value has been set.
   *
   * @returns any
   */
  get() {}

  /**
   * Returns the pointer to the raw memory paged location pointed to by the object.
   *
   * @returns ptr
   */
  raw_pointer() {}

}

/**
 * This class allows creating and spawning operating system processes
 * and using them to run functions.
 */
class Process {

  /**
   * Creates a new instance of Process for the function _`fn`_. This
   * constructor accepts an optional PagedValue.
   *
   * The function passed to a process must accept at least one parameter which
   * will be passed the instance of the process itself and at most two parameters
   * if the process was initialized with a PagedValue.
   *
   * @param function fn
   * @param PageValue? paged
   * @constructor
   */
  Process(fn, paged) {}

  /**
   * Returns the ID of the process or `-1` if the process is in an invalid
   * state or has not been started.
   *
   * @returns number
   */
  id() {}

  /**
   * Adds a new listener to be called when the process finishes execution.
   * @param function fn
   */
  on_complete(fn) {}

  /**
   * Starts/runs the process. This function returns `true` or `false` if the
   * process is in an invalid state.
   *
   * @returns boolean
   */
  start() {}

  /**
   * Awaits for the process to finish running and returns it's exit code or `-1`
   * if the process is in an invalid state. Await can be used without `start()`.
   * If `await()` is called without a previous call to start(), the await
   * automatically calls start().
   *
   * @returns number
   */
  await() {}

  /**
   * Returns `true` if the process is running or `false` if not.
   *
   * @returns boolean
   */
  is_alive() {}

  /**
   * Kills the running process. Returns `true` if the process was successfully
   * killed or `false` otherwise.
   *
   * @returns boolean
   */
  kill() {}

}

/**
 * Creates a new instance of Process for the function _`fn`_. This
 * constructor accepts an optional PagedValue.
 *
 * The function passed to a process must accept at least one parameter which
 * will be passed the instance of the process itself and at most two parameters
 * if the process was initialized with a PagedValue.
 *
 * @param function fn
 * @param PageValue? paged
 * @default
 */
def process(fn, paged) {}
