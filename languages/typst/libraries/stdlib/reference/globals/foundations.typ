/// Constructs spreadable arguments in place.
/// ```typst
/// #let args = arguments(
/// stroke: red,
/// inset: 1em,
/// [Body],
/// )
/// #box(..args)
/// ```
#let args(..args) = args

/// Converts a value to an array.
/// ```typst
/// #let hi = "Hello 😃"
/// #array(bytes(hi))
/// ```
#let array(value) = array

/// Converts a value to bytes.
/// ```typst
/// #bytes("Hello 😃") \
/// #bytes((123, 160, 22, 0))
/// ```
#let bytes(value) = bytes

/// Creates a new datetime.
/// ```typst
/// #datetime(
/// year: 2012,
/// month: 8,
/// day: 3,
/// ).display()
/// ```
#let datetime(year: year, month: month, day: day, hour: hour, minute: minute, second: second) = datetime

/// Converts a value to a `decimal`.
/// ```typst
/// #decimal("1.222222222222222")
/// ```
#let decimal(value) = decimal

/// Converts a value into a dictionary.
/// ```typst
/// #dictionary(sys).at("version")
/// ```
#let dictionary(value) = dictionary

/// Creates a new duration.
/// ```typst
/// #duration(
/// days: 3,
/// hours: 12,
/// ).hours()
/// ```
#let duration(seconds: seconds, minutes: minutes, hours: hours, days: days, weeks: weeks) = duration

/// Converts a value to a float.
/// ```typst
/// #float(false) \
/// #float(true) \
/// #float(4) \
/// #float(40%) \
/// #float("2.7") \
/// #float("1e5")
/// ```
#let float(value) = float

/// Converts a value to an integer. Raises an error if there is an attempt to parse an invalid string or produce an integer that doesn't fit into a 64-bit signed integer.
/// ```typst
/// #int(false) \
/// #int(true) \
/// #int(2.7) \
/// #int(decimal("3.8")) \
/// #(int("27") + int("4")) \
/// #int("beef", base: 16)
/// ```
#let int(value, base: base) = int

/// Creates a label from a string.
#let label(name) = label

/// Fails with an error.
#let panic(..values) = never

/// Ensures that a condition is fulfilled.
#let assert(condition, message: message) = none

/// Evaluates a string as Typst code.
/// ```typst
/// #eval("1 + 1") \
/// #eval("(1, 2, 3, 4)").len() \
/// #eval("*Markup!*", mode: "markup") \
/// ```
#let eval(source, mode: mode, scope: scope) = value

/// Creates a path from a string.
#let path(path) = path

/// Loads a WebAssembly module.
/// ```typst
/// #let myplugin = plugin("hello.wasm")
/// #let concat(a, b) = str(
/// myplugin.concatenate(
/// bytes(a),
/// bytes(b),
/// )
/// )
///
/// #concat("hello", "world")
/// ```
#let plugin(source) = module

/// Returns the string representation of a value.
/// ```typst
/// #none vs #repr(none) \
/// #"hello" vs #repr("hello") \
/// #(1, 2) vs #repr((1, 2)) \
/// #[*Hi*] vs #repr([*Hi*])
/// ```
#let repr(value) = str

/// Turns a value into a selector. The following values are accepted: - An element function like a `heading` or `figure`. - A @str[string] or @regex[regular expression]. - A `{<label>}`. - A @location. - A more complex selector like `{heading.where(level: 1)}`.
#let selector(target) = selector

/// Converts a value to a string.
/// ```typst
/// #str(10) \
/// #str(4000, base: 16) \
/// #str(2.7) \
/// #str(1e8) \
/// #str(<intro>)
/// ```
#let str(value, base: base) = str

/// Create a regular expression from a string.
#let regex(regex) = regex

/// Create a custom symbol with modifiers.
#let symbol(..variants) = symbol

/// Returns the current export target.
#let target() = target

/// Determines a value's type.
/// ```typst
/// #type(12) \
/// #type(14.7) \
/// #type("hello") \
/// #type(<glacier>) \
/// #type([Hi]) \
/// #type(x => x + 1) \
/// #type(type)
/// ```
#let type(value) = type

/// Creates a new version.
/// ```typst
/// #version() \
/// #version(1) \
/// #version(1, 2, 3, 4) \
/// #version((1, 2, 3, 4)) \
/// #version((1, 2), 3)
/// ```
#let version(..components) = version
