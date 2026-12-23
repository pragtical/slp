import enum

/**
 * The enum class provides the interface for creating enumerations.
 *
 * @printable
 */
class Enum {

  /**
   * The constructor of the Enum class accepts a list of symbolic names or a
   * dictionary of name to unique value mapping and returns a copy of the Enum
   * class that represents the enumeration.
   *
   * @param {list|dict} data
   * @param bool? unique = true
   * @constructor
   */
  Enum(data, unique) {}

  /**
   * Returns the symbolic keys of an enumeration.
   *
   * For example:
   *
   * ```blade-repl
   * %> var Color = enum({
   * ..   Red: 'r',
   * ..   Green: 'g',
   * ..   Blue: 'b',
   * .. })
   * %>
   * %> enum.keys(Color)
   * [Red, Green, Blue]
   * ```
   *
   * @param Enum enum
   * @returns list[string]
   */
  static keys(enum) {}

  /**
   * Returns possible numeric values of an enumeration.
   *
   * For example:
   *
   * ```blade-repl
   * %> var Gender = enum(['Male', 'Female'])
   * %>
   * %> enum.values(Gender)
   * [0, 1]
   * ```
   *
   * @param Enum enum
   * @returns list[number|string]
   */
  static values(enum) {}

  /**
   * Returns the enumeration as a key/value dictionary.
   *
   * For example:
   *
   * ```blade-repl
   * %> var Gender = enum(['Male', 'Female'])
   * %>
   * %> enum.to_dict(Gender)
   * {Male: 0, Female: 1}
   * ```
   *
   * @param Enum enum
   * @returns dict
   */
  static to_dict(enum) {}

  /**
   * Returns the enumeration as a value/key dictionary.
   *
   * For example:
   *
   * ```blade-repl
   * %> var Speed = enum({
   * ..   Slow: 1,
   * ..   Sluggish: 1,
   * ..   Fast: 2,
   * .. }, false)
   * %>
   * %> enum.to_value_dict(Speed)
   * {1: Sluggish, 2: Fast}
   * ```
   *
   * > **NOTE:**
   * >
   * > It is important to remember that dictionaries cannot contain
   * > duplicates themselves so all enumeration keys that share the
   * > same value will be represented as one. This is in fact not an
   * > error since the values are originally the same like in the
   * > example above where `Speed.Slow` and `Speed.Sluggish` are
   * > actually the same.
   *
   * @param Enum enum
   * @returns dict
   */
  static to_value_dict(enum) {}

  /**
   * Returns `true` if the enumeration contains the given symbolic key or
   * `false` if otherwise.
   *
   * For example:
   *
   * ```blade-repl
   * %> var Holiday = enum([
   * ..   'Christmas',
   * ..   'Easter',
   * ..   'NewYear'
   * .. ])
   * %>
   * %> enum.has(Holiday, 'NineEleven')
   * false
   * %> enum.has(Holiday, 'Easter')
   * true
   * ```
   *
   * @param Enum enum
   * @param string key
   * @returns bool
   */
  static has(enum, key) {}

  /**
   * Returns the value of an enumeration if it is a valid value for the enumeration
   *
   * ```blade-repl
   * %> var Gender = enum(['Male', 'Female'])
   * %> %> enum.ensure(Gender, 0)
   * 0
   * ```
   *
   * or raises Exception if the value is invalid.
   *
   * ```blade-repl
   * %> var Gender = enum(['Male', 'Female'])
   * %> enum.ensure(Gender, 2)
   * Unhandled Exception: unknown key/value in specified enumeration
   *   StackTrace:
   *     <repl>:1 -> @.script()
   * ```
   *
   * @param Enum enum
   * @param any value
   * @returns any
   * @raises Exception
   */
  static ensure(enum, value) {}

}

/**
 * The default export of the enum module used to create enums.
 *
 * See [[enum.Enum]]
 */
def enum(data, unique) {}

/**
 * Exported Enum.has static function for module access.
 *
 * See [[enum.Enum.has]]
 */
def has(enum, key) {}

/**
 * Exported Enum.keys static function for module access.
 *
 * See [[enum.Enum.keys]]
 */
def keys(enum) {}

/**
 * Exported Enum.values static function for module access.
 *
 * See [[enum.Enum.values]]
 */
def values(enum) {}

/**
 * Exported Enum.ensure static function for module access.
 *
 * See [[enum.Enum.ensure]]
 */
def ensure(enum, value) {}

/**
 * Exported Enum.to_dict static function for module access.
 *
 * See [[enum.Enum.to_dict]]
 */
def to_dict(enum) {}

/**
 * Exported Enum.to_value_dict static function for module access.
 *
 * See [[enum.Enum.to_value_dict]]
 */
def to_value_dict(enum) {}
