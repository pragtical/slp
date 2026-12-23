import template.functions

/**
 * Template function to return the length of an iterable.
 *
 * Example:
 *
 * ```wire
 * {{ value|length }}
 * ```
 *
 * If _value_ is **Example**, output will be **7**.
 */
def length(value) {}

/**
 * Template function to convert a string or an object's string representation
 * to upper case variant.
 *
 * Example:
 *
 * ```wire
 * {{ value|upper }}
 * ```
 *
 * If _value_ is **Example text**, output will be **EXAMPLE TEXT**.
 */
def upper(value) {}

/**
 * Template function to convert a string or an object's string representation
 * to lower case variant.
 *
 * Example:
 *
 * ```wire
 * {{ value|lower }}
 * ```
 *
 * If _value_ is **I'm LOVING this**, output will be **i'm loving this**.
 */
def lower(value) {}

/**
 * Template function to check if object _value_ is same as the _expected_.
 *
 * Example:
 *
 * ```wire
 * {{ value|is='Jane' }}
 * ```
 *
 * If value was **Jane**, it will return `true`.
 *
 * You can also pass another variable name, a number or one of `true`,
 * `false`, and `nil` directly (without quotes).
 *
 * @param any expected
 */
def is(value, expected) {}

/**
 * Template function to check if object _value_ is NOT the same as _expected_.
 *
 * Example:
 *
 * ```wire
 * {{ value|not=false }}
 * ```
 *
 * If value was __true__, it will return `false`.
 *
 * It accepts the same set of parameters accepted by the `is` template modifier.
 *
 * @param any expected
 */
def not(value, expected) {}

/**
 * Template function to check if an iterable is empty.
 *
 * Example:
 *
 * ```wire
 * {{ value|empty }}
 * ```
 *
 * If value is an _empty string_, it will return `true`.
 */
def empty(value) {}

/**
 * Template function to reverse a string or the string representation of an object.
 *
 * Example:
 *
 * ```wire
 * {{ value|reverse }}
 * ```
 *
 * If value is **banana**, output will be **ananab**.
 */
def reverse(value) {}

/**
 * Template function to convert an object of any type to a string.
 *
 * Example:
 *
 * ```wire
 * {{ value|string }}
 * ```
 *
 * If value was a list `[1,2,3]`, output will be the string **[1, 2, 3]**.
 */
def string(value) {}

/**
 * Template function to trim a string.
 *
 * Example:
 *
 * ```wire
 * {{ value|trim }}
 * ```
 *
 * If value is `   Jane   `, output will be `Jane`.
 */
def trim(value) {}

/**
 * Template function to convert a string to a title case.
 *
 * Example:
 *
 * ```wire
 * {{ value|title }}
 * ```
 *
 * If value is **jane IS a fine girl**, output will be **Jane Is A Fine Girl**.
 */
def title(value) {}

/**
 * Template function to return a default string value if the value
 * passed resolves to a Blade false expression. For example, when a
 * string is empty or nil.
 *
 * Example:
 *
 * ```wire
 * {{ value|alt=30 }}
 * ```
 *
 * If value is **-1**, out put will be **30**.
 *
 * @param string alternative
 */
def alt(value, alternative) {}

/**
 * Template function to return the first item in an iterable.
 *
 * Example:
 *
 * ```wire
 * {{ value|first }}
 * ```
 *
 * If value is a list `['mango', 'apple', 'oranges']`, output will be **mango**.
 */
def first(value) {}

/**
 * Template function to return the last item in an iterable.
 *
 * Example:
 *
 * ```wire
 * {{ value|last }}
 * ```
 *
 * If value is a list `['mango', 'apple', 'oranges']`, output will be **oranges**.
 */
def last(value) {}

/**
 * Template function to replace newlines with HTML line breaks.
 *
 * Example:
 *
 * ```wire
 * {{ value|line_breaks }}
 * ```
 *
 * If value is `Hello\nWorld`, output will be `Hello<br/>World`.
 */
def line_breaks(value) {}

/**
 * Template function to left pad a string.
 *
 * Example:
 *
 * ```wire
 * {{ value|lpad=10 }}
 * ```
 *
 * If value is `Jane`, output will be `      Jane`.
 *
 * @param number count.
 */
def lpad(value, count) {}

/**
 * Template function to right pad a string.
 *
 * Example:
 *
 * ```wire
 * {{ value|rpad=10 }}
 * ```
 *
 * If value is `Jane`, output will be `Jane      `.
 *
 * @param number count.
 */
def rpad(value, count) {}

/**
 * Template function to join an iterable using a string glue.
 *
 * Example:
 *
 * ```wire
 * {{ value|join='-' }}
 * ```
 *
 * If value is a list `['a', 'b', 'c']`, output will be **a-b-c**.
 *
 * @param string glue
 */
def join(value, glue) {}

/**
 * Template function to return the url encoded value of a string.
 *
 * Example:
 *
 * ```wire
 * {{ value|url_encode }}
 * ```
 *
 * If value is **https://www.example.org/foo?a=b&c=d**, output will be **https://www.example.org/foo%3Fa%3Db&c%3Dd**.
 */
def url_encode(value) {}

/**
 * Template string to return the JSON encoded string for a value.
 *
 * Example:
 *
 * ```wire
 * {{ value|json }}
 * ```
 *
 * If value is a dictionary `{name: 'Xavier'}`, output will be **{"name":"Xavier"}**.
 */
def json(value) {}

/**
 * Import `template.functions` and use `functions.mapping`.
 */
var mapping
