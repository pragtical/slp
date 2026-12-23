import args

/**
 * value type none
 */
var NONE

/**
 * value type integer (allows numbers, but floors them to integers)
 */
var INT

/**
 * value type number
 */
var NUMBER

/**
 * value type boolean (accepts `1` and `0` as well as `true`
 * and `false` as valid values).
 */
var BOOL

/**
 * value type string
 */
var STRING

/**
 * value type for list
 */
var LIST

/**
 * value type enumeration choices.
 */
var CHOICE

/**
 * # /**
 * #  * value type optional.
 * #
 */
var OPTIONAL

/**
 * Commandline argument exception.
 */
class ArgsException < Exception {

}

/**
 * A configurable commandline parser.
 */
class Parser < _Optionable {

  /**
   * A list of commands supported by the parser.
   */
  var commands

  /**
   * A list of positional values supported by the parser.
   */
  var indexes

  /**
   * Import `args` and use `instance.Parser(name, default_help)`.
   * @param string name: Refers to the name of the cli program.
   * @param bool? default_help: Whether to show help when no command or option is matched or not &mdash; Default value is `true`.
   * @constructor
   */
  Parser(name, default_help) {}

  /**
   * Adds a support for a new command to the parser.
   *
   * The `opts` dictionary can contain one or more of:
   *
   * - `short_name`: A shorter version of the option name parsed via
   * single hyphens (`-`) without the hyphen. For example, short_name `v`
   * will match `-v` in the commandline.
   * - `type`: type must be one of the args types and will indicate
   * how the parsed data should be interpreted in the final result.
   * - `value`: tells the parser the default value for this option.
   * - `choices`: a list of allowed options or a dictionary of allowed
   * options with their respective descriptions.
   *
   * @note the `choices` option only works for type `CHOICE`.
   * @param string name
   * @param string? help
   * @param dict? opts
   */
  add_option(name, help, opts) {}

  /**
   * Adds a support for a new command to the parser.
   *
   * The `opts` dictionary can contain one or more of:
   *
   * - `type`: type must be one of the args types and will indicate
   * how the parsed data should be interpreted in the final result.
   * - `choices`: a list of allowed options or a dictionary of allowed
   * options with their respective descriptions.
   * - The `action` property must be a function.
   *
   * @note the `choices` option only works for type `CHOICE`.
   * @param string name
   * @param string? help
   * @param dict? opts
   */
  add_command(name, help, opts) {}

  /**
   * Adds a support for a new positional argument to the parser.
   *
   * The `opts` dictionary can contain one or more of:
   *
   * - `type`: type must be one of the args types and will indicate
   * how the parsed data should be interpreted in the final result.
   * - `value`: tells the parser the default value for this index.
   * - `choices`: a list of allowed options or a dictionary of allowed
   * values with their respective descriptions.
   *
   * @note the `choices` option only works for type `CHOICE`.
   * @param string name
   * @param string? help
   * @param dict? opts
   */
  add_index(name, help, opts) {}

  /**
   * Parses the commandline arguments and returns a dictionary of command
   * and options.
   *
   * For example, parsing the commandline
   *
   * ```
   * blade test.b install 5 --verbose
   * ```
   *
   * may yield such a result as similar to the one below.
   *
   * ```
   * {options: {verbose: true}, command: {name: install, value: 5}}
   * ```
   *
   * @returns dict
   */
  parse() {}

  /**
   * Show the help message.
   */
  help() {}

}
