// A V module to parse, map and document different command line option flag styles (as typically found in `os.args`).
module flag

  // Use `flag.max_args_number` for the declared value `4048`.
  pub const max_args_number

  // used for formatting usage message
  pub const space
  // Underline in `flag`, defined as `'-----------------------------------------------'`.
  pub const underline
  // Select one of the field hints alternatives in `flag`. Use the named variants when matching a value.
  pub enum FieldHints
  // Select one of the parse mode alternatives in `flag`. Use the named variants when matching a value.
  pub enum ParseMode
  // Select one of the show alternatives in `flag`. Use the named variants when matching a value.
  pub enum Show
  // Select one of the style alternatives in `flag`. Use the named variants when matching a value.
  pub enum Style

  // max_width returns the total width of the `DocLayout`.
  pub fn (s DocLayout) max_width() int

  // str returns a string representation of the given array of Flags.
  pub fn (s Flag) str() string

  // fields_docs returns every line of the combined field documentation.
  pub fn (s FlagMapper) fields_docs(dc DocConfig) ![]string

  // `handled_positions` returns unique, sorted position indices from the input args that were consumed during parsing.
  pub fn (s FlagMapper) handled_positions() []int

  // no_matches returns any flags from the `input` array, in order of appearance, that could *not* be matched against any fields.
  // This method should be called *after* `to_struct[T]()`.
  pub fn (s FlagMapper) no_matches() []string

  // parse parses `T` to an internal data representation.
  pub fn (s FlagMapper) parse() !

  // parsed_flags returns all parsed flags in order of position.
  pub fn (s FlagMapper) parsed_flags() []FlagData

  // to_doc returns a "usage" style documentation `string` generated from the internal data structures generated via the `parse()` function.
  pub fn (s FlagMapper) to_doc(dc DocConfig) !string

  // to_struct returns `defaults` or a new instance of `T` that has the parsed flags from `input` mapped to the fields of struct `T`.
  pub fn (s FlagMapper) to_struct(defaults ?T) !T

  // allow_unknown_args - call this method, if your program has sub commands, that have their own arguments.
  // After calling it, the subcommand arguments (which generally are not known to your parent program),
  // will not cause the validation in .finalize() to fail.
  pub fn (s FlagParser) allow_unknown_args()

  // application changes the application name to be used in 'usage' output.
  pub fn (s FlagParser) application(name string)

  // arguments_description sets the description field of the parser.
  // This field is usually shown when the `--help` option is given to the program.
  pub fn (s FlagParser) arguments_description(description string)

  // bool defines and parses a bool flag/option named `name`.
  // If that flag is given by the user, then it returns its parsed bool value.
  // When it is not, it returns the default value in `bdefault`.
  // When the given value is not `true` or `false`, it returns `bdefault`, and finalize() fails.
  // When the flag is given more than once, the last value wins.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) bool(name string, abbr u8, bdefault bool, usage string, c FlagConfig) bool

  // bool_opt returns an option with the bool value of the given command line flag, named `name`.
  // It returns an error, when the flag is not given by the user, or when its value is not
  // `true` or `false`; finalize() then fails too.
  // When the flag is given more than once, the last value wins.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) bool_opt(name string, abbr u8, usage string, c FlagConfig) !bool

  // bool_val is a generic version of `bool` that supports optional defaults.
  // Use `?bool(none)` as default to receive an optional result.
  pub fn (s FlagParser) bool_val(name string, abbr u8, bdefault T, usage string, c FlagConfig) T

  // description appends to the application description lines, shown in the help/usage screen.
  pub fn (s FlagParser) description(desc string)

  // finalize - return all remaining arguments (non options).
  // Call .finalize() after all arguments are defined.
  // The remaining arguments are returned in the same order they are
  // defined on the command line. If additional flags are found, i.e.
  // (things starting with '--' or '-'), it returns an error.
  // It also returns an error, when a defined flag was given an invalid value,
  // like `--n abc` for an int flag.
  pub fn (s FlagParser) finalize() ![]string

  // float defines and parses a floating point flag, named `name`.
  // When the flag is given by the user, it returns its parsed floating point value.
  // When it is not, it returns the value in `fdefault`.
  // When the given value is not a number, or is too large for an `f64`, it returns `fdefault`,
  // and finalize() fails.
  // When the flag is given more than once, the last value wins; `float_multi` returns them all.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) float(name string, abbr u8, fdefault f64, usage string, c FlagConfig) f64

  // float_multi returns all floating point values, associated with the flag named `name`.
  // When no values for that flag are found, it returns an empty array.
  // Values that are not numbers, or are too large for an `f64`, are left out, and finalize() fails.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) float_multi(name string, abbr u8, usage string, c FlagConfig) []f64

  // float_opt returns an option with the floating point value, associated with the flag in `name`.
  // When the flag is not given by the user, it returns an error.
  // When its value is not a number, or is too large for an `f64`, it returns an error too,
  // and finalize() fails.
  // When the flag is given more than once, the last value wins.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) float_opt(name string, abbr u8, usage string, c FlagConfig) !f64

  // float_val is a generic version of `float` that supports optional defaults.
  // Use `?f64(none)` as default to receive an optional result.
  pub fn (s FlagParser) float_val(name string, abbr u8, fdefault T, usage string, c FlagConfig) T

  // footer - adds a footnote, that will be shown at the bottom of the help screen.
  pub fn (s FlagParser) footer(footer string)

  // int defines and parses an integer flag, named `name`.
  // When the flag is given by the user, it returns its parsed integer value.
  // When it is not, it returns the integer value in `idefault`.
  // When the given value is not an integer, or does not fit in an `int`, it returns `idefault`,
  // and finalize() fails.
  // When the flag is given more than once, the last value wins; `int_multi` returns them all.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) int(name string, abbr u8, idefault int, usage string, c FlagConfig) int

  // int_multi returns all values associated with the provided flag in `name`.
  // When that flag has no values, it returns an empty array.
  // Values that are not integers, or do not fit in an `int`, are left out, and finalize() fails.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) int_multi(name string, abbr u8, usage string, c FlagConfig) []int

  // int_opt returns an option with the integer value, associated with the flag in `name`.
  // When the flag is not given by the user, it returns an error.
  // When its value is not an integer, or does not fit in an `int`, it returns an error too,
  // and finalize() fails.
  // When the flag is given more than once, the last value wins.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) int_opt(name string, abbr u8, usage string, c FlagConfig) !int

  // int_val is a generic version of `int` that supports optional defaults.
  // Use `?int(none)` as default to receive an optional result.
  pub fn (s FlagParser) int_val(name string, abbr u8, idefault T, usage string, c FlagConfig) T

  // limit_free_args restricts the list of free arguments (non options) to be between `min` and `max` in length.
  // If the user gives more or less free arguments to the program, the parser will return an error.
  pub fn (s FlagParser) limit_free_args(min int, max int) !

  // limit_free_args_to_at_least restricts the list of free arguments (non options) to be at least `n` in length.
  // If the user gives less free arguments to the program, the parser will return an error.
  pub fn (s FlagParser) limit_free_args_to_at_least(n int) !

  // limit_free_args_to_exactly restricts the list of free arguments (non options) to be at exactly `n` in length.
  // If the user gives more or less free arguments to the program, the parser will return an error.
  pub fn (s FlagParser) limit_free_args_to_exactly(n int) !

  // remaining_parameters will return all remaining parameters.
  // Call .remaining_parameters() *AFTER* you have defined all options
  // that your program needs. remaining_parameters will also print any
  // parsing errors and stop the program. Use .finalize() instead, if
  // you want more control over the error handling.
  pub fn (s FlagParser) remaining_parameters() []string

  // skip_executable - removes the first argv (it usually contains the executable name).
  // In most cases you do not need it for flag parsing.
  // This method, allows you to use `mut fp := flag.new_flag_parser(arguments())` directly.
  pub fn (s FlagParser) skip_executable()

  // stop_on_first_non_flag separates flags from the first positional argument onward.
  // Call it after skip_executable and before defining flags. List every option spelling
  // that takes a value, e.g. stop_on_first_non_flag('--number', '-n', '--name').
  // Other options are booleans; long and single-letter options allow a true/false value.
  // The boundary is fixed before getters run, so their order does not affect parsing.
  pub fn (s FlagParser) stop_on_first_non_flag(value_flags ...string)

  // string defines and parses a string flag/option, named `name`.
  // If that flag is given as an option, then its parsed value is returned as a string.
  // When it is not, it returns the default string value in `sdefault`.
  // When the flag is given more than once, the last value wins; `string_multi` returns them all.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) string(name string, abbr u8, sdefault string, usage string, c FlagConfig) string

  // string_multi returns all string values, associated with the flag named `name`.
  // When no values for that flag are found, it returns an empty array.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) string_multi(name string, abbr u8, usage string, c FlagConfig) []string

  // string_opt returns an option with the string value, associated with the flag in `name`.
  // When the flag is not given by the user, it returns an error.
  // When the flag is given more than once, the last value wins.
  // This version supports abbreviations.
  // This version supports a custom value description.
  pub fn (s FlagParser) string_opt(name string, abbr u8, usage string, c FlagConfig) !string

  // string_val is a generic version of `string` that supports optional defaults.
  // Use `?string(none)` as default to receive an optional result.
  pub fn (s FlagParser) string_val(name string, abbr u8, sdefault T, usage string, c FlagConfig) T

  // usage returns a nicely formatted usage screen, containing all the possible options, as well as the description for the program.
  // That screen is usually shown when the `--help` option is given to the program.
  pub fn (s FlagParser) usage() string

  // usage_example - add an usage example.
  // All examples will be listed in the help screen.
  // If you do not give any examples, then a default usage
  // will be shown, based on whether the application takes
  // options and expects additional parameters.
  pub fn (s FlagParser) usage_example(example string)

  // version changes the application version to be used in 'usage' output.
  pub fn (s FlagParser) version(vers string)

  // new_flag_parser - create a new flag parser for the given args.
  pub fn new_flag_parser(args []string) &FlagParser

  // to_doc returns a "usage" style documentation `string` generated from attributes on `T` or via the `dc` argument.
  pub fn to_doc(dc DocConfig) !string

  // to_struct returns `T` with field values sat to any matching flags in `input`.
  // to_struct also returns any flags from `input`, in order of appearance, that could *not* be matched
  // with any field on `T`.
  pub fn to_struct(input []string, config ParseConfig) !(T, []string)

  // using returns `defaults` with field values overwritten with any matching flags in `input`.
  // Any field that could *not* be matched with a flag will have the same value as the
  // field(s) passed as `defaults`.
  // using also returns any flags from `input`, in order of appearance, that could *not* be matched
  // with any field on `T`.
  pub fn using(defaults T, input []string, config ParseConfig) !(T, []string)
  // Options for doc in `flag`. Pass to `flag.FlagMapper.fields_docs()` and `flag.FlagMapper.to_doc()`.
  pub struct DocConfig {
  pub:

    // delimiter used for flags
    delimiter string

    // application description
    description string

    // doc strings for each field (overwrites @[doc: xxx] attributes)
    fields map[string]string

    // application description footer written after auto-generated flags list/ field descriptions
    footer string

    // documentation layout
    layout DocLayout

    // application name
    name string

    // documentation options
    options DocOptions

    // expected flag style
    style Style

    // application version
    version string
  }
  // Represents doc layout in `flag`. Available operations include `max_width`.
  pub struct DocLayout {
  pub:

    // Defaults to `28` when omitted from the `DocLayout` initializer.
    description_padding int

    // Defaults to `50` when omitted from the `DocLayout` initializer.
    description_width int

    // Defaults to `2` when omitted from the `DocLayout` initializer.
    flag_indent int
  }
  // Options for doc in `flag`. Inspect `compact`, `flag_header` and `show` on an instance.
  pub struct DocOptions {
  pub:
    // Controls compact for `DocOptions`. Example initializer: `compact: true`.
    compact bool
    // Set flag header when constructing `DocOptions`. Defaults to `'\nOptions:'`.
    flag_header string
    // Set show when constructing `DocOptions`. Defaults to `~Show.zero()`.
    show Show
  }

  // data object storing information about a defined flag
  pub struct Flag {
  pub:

    // shortcut
    abbr u8

    // and also the default value, when the flag is not given
    default_value string
    // Whether `Flag` has default. Used by `str()`.
    has_default bool

    // name as it appears on command line
    name string

    // help message
    usage string

    // something like '<arg>' that appears in usage,
    val_desc string
  }
  // Options for flag in `flag`. Pass to `flag.FlagParser.bool()` and `flag.FlagParser.bool_opt()`.
  pub struct FlagConfig {
  pub:

    // descriptive string for an argument
    val_desc string
  }
  // Represents flag mapper in `flag`. Available operations include `fields_docs`, `handled_positions` and `no_matches`.
  pub struct FlagMapper {
  pub:
    // Config of `FlagMapper`. This field is required when constructing the value. Used by `parse()`.
    config ParseConfig
    // Input of `FlagMapper`. This field is required when constructing the value. Used by `no_matches()` and `parse()`.
    input []string
  }

  // FlagParser is the heart of the `flag` module.
  // That structure is created with `mut parser := flag.new_flag_parser(os.args)`,
  // The returned instance can be further customised by calling various methods,
  // for specifying the accepted options and their values. The user should finally
  // call `rest := parser.finalize()!` to get the rest of the non optional arguments
  // (if there are any left).
  pub struct FlagParser {
  pub:

    // all options after `--` are ignored, and will be passed to the application unmodified
    all_after_dashdash []string

    // whether passing undescribed arguments is allowed
    allow_unknown_args bool
    // Application description of `FlagParser`. Used by `description()` and `usage()`.
    application_description string
    // Application name of `FlagParser`. Used by `application()` and `usage()`.
    application_name string
    // Application version of `FlagParser`. Used by `version()` and `usage()`.
    application_version string

    // the current list of processed args
    args []string
    // Args description of `FlagParser`. Used by `arguments_description()` and `usage()`.
    args_description string

    // Usage: ${appname} ${usage_examples[0]}`
    //    or: ${appname} ${usage_examples[1]}`
    // etc
    default_help_label string
    // Default version label of `FlagParser`. Defaults to `'output version information and exit'`.
    default_version_label string

    // registered flags
    flags []Flag

    // when set, --help will display all the collected footers at the bottom.
    footers []string

    // the index of a `--`, -1 if there is not any
    idx_dashdash int
    // Maximum free args tracked by `FlagParser`. Used by `limit_free_args_to_exactly()` and `limit_free_args()`.
    max_free_args int
    // Minimum free args tracked by `FlagParser`. Used by `limit_free_args_to_at_least()` and `limit_free_args_to_exactly()`.
    min_free_args int

    // documentation options
    options DocOptions

    // the original arguments to be parsed
    original_args []string

    // whether to stop parsing flags at the first non-flag argument
    stop_on_first_non_flag bool

    // when set, --help will print:
    usage_examples []string
  }
  // Options for parse in `flag`. Pass to `flag.to_struct()` and `flag.using()`.
  pub struct ParseConfig {
  pub:

    // delimiter used for flags
    delimiter string

    // return errors for unknown or malformed flags per default
    mode ParseMode

    // skip this amount in the input argument array, usually `1` for skipping executable or subcmd entry
    skip u16

    // single, usually '--', string that stops parsing flags/options
    stop ?string

    // expected flag style
    style Style
  }
