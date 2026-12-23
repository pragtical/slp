/** The Date class provides a basic structure for date and time related information. Date instances can be created by */
class Date {

  /** Creates a new date object from the given arguments. */
  function new(year:Int, month:Int, day:Int, hour:Int, min:Int, sec:Int): Void

  /** Returns the timestamp (in milliseconds) of `this` date. On cpp and neko, this function only has a second resolution, so the result will always be a multiple of `1000.0`, e.g. `1454698271000.0`. To obtain the current timestamp with better precision on cpp and neko, see the `Sys.time` API. */
  function getTime(): Float

  /** Returns the hours of `this` Date (0-23 range) in the local timezone. */
  function getHours(): Int

  /** Returns the minutes of `this` Date (0-59 range) in the local timezone. */
  function getMinutes(): Int

  /** Returns the seconds of `this` Date (0-59 range) in the local timezone. */
  function getSeconds(): Int

  /** Returns the full year of `this` Date (4 digits) in the local timezone. */
  function getFullYear(): Int

  /** Returns the month of `this` Date (0-11 range) in the local timezone. Note that the month number is zero-based. */
  function getMonth(): Int

  /** Returns the day of `this` Date (1-31 range) in the local timezone. */
  function getDate(): Int

  /** Returns the day of the week of `this` Date (0-6 range, where `0` is Sunday) in the local timezone. */
  function getDay(): Int

  /** Returns the hours of `this` Date (0-23 range) in UTC. */
  function getUTCHours(): Int

  /** Returns the minutes of `this` Date (0-59 range) in UTC. */
  function getUTCMinutes(): Int

  /** Returns the seconds of `this` Date (0-59 range) in UTC. */
  function getUTCSeconds(): Int

  /** Returns the full year of `this` Date (4 digits) in UTC. */
  function getUTCFullYear(): Int

  /** Returns the month of `this` Date (0-11 range) in UTC. Note that the month number is zero-based. */
  function getUTCMonth(): Int

  /** Returns the day of `this` Date (1-31 range) in UTC. */
  function getUTCDate(): Int

  /** Returns the day of the week of `this` Date (0-6 range, where `0` is Sunday) in UTC. */
  function getUTCDay(): Int

  /** Returns the time zone difference of `this` Date in the current locale to UTC, in minutes. */
  function getTimezoneOffset(): Int

  /** Returns a string representation of `this` Date in the local timezone using the standard format `YYYY-MM-DD HH:MM:SS`. See `DateTools.format` for other formatting rules. */
  function toString(): String

  /** Returns a Date representing the current local time. */
  static function now(): Date

  /** Creates a Date from the timestamp (in milliseconds) `t`. */
  static function fromTime(t:Float): Date

  /** Creates a Date from the formatted string `s`. The following formats are accepted by the function: */
  static function fromString(s:String): Date
}
