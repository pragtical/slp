// Use `import toml.ast` for AST support. The module provides `Bare`, `Bool`, `Comment` and `Date`.
module ast

  // str returns the `string` representation of the `Bare` type.
  pub fn (s Bare) str() string

  // str returns the `string` representation of the `Bool` type.
  pub fn (s Bool) str() string

  // str returns the `string` representation of the `Comment` type.
  pub fn (s Comment) str() string

  // str returns the `string` representation of the `Date` type.
  pub fn (s Date) str() string

  // str returns the `string` representation of the `DateTime` type.
  pub fn (s DateTime) str() string

  // str returns the `string` representation of the `DateTimeType` type.
  pub fn (s DateTimeType) str() string

  // str returns the `string` representation of the `EOF` type.
  pub fn (s EOF) str() string

  // str returns the string representation of the key. This is implemented
  // by all the variants of Key.
  pub fn (s Key) str() string

  // str returns the `string` representation of the `Null` type
  pub fn (s Null) str() string

  // f64 returns the `n Number` as an `f64` value.
  pub fn (s Number) f64() f64

  // i64 returns the `n Number` as an `i64` value.
  pub fn (s Number) i64() i64

  // str returns the `string` representation of the `Number` type.
  pub fn (s Number) str() string

  // str returns the `string` representation of the `Quoted` type.
  pub fn (s Quoted) str() string

  // str returns the string representation of the root node.
  pub fn (s Root) str() string

  // str returns the `string` representation of the `Time` type.
  pub fn (s Time) str() string

  // str outputs the value in JSON-like format for eased
  // debugging
  pub fn (s Value) str() string

  // Bare is the data representation of a TOML bare type (`bare_key = ...`).
  // Bare types can appear only as keys in TOML documents. Otherwise they take the
  // form of Bool or Numbers.
  pub struct Bare {
  pub:
    // Source position of the `Bare` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Bare`. Used by `str()`.
    text string
  }

  // Bool is the data representation of a TOML boolean type (`... = true`).
  // Bool types can appear only as values in TOML documents. Keys named `true` or `false`
  // are considered as Bare types.
  pub struct Bool {
  pub:
    // Source position of the `Bool` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Bool`. Used by `str()`.
    text string
  }

  // Comment is the data representation of a TOML comment (`# This is a comment`).
  pub struct Comment {
  pub:
    // Source position of the `Comment` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Comment`. Used by `str()`.
    text string
  }

  // Date is the data representation of a TOML date type (`YYYY-MM-DD`).
  // Date types can appear both as keys and values in TOML documents.
  // Keys named like dates e.g. `1980-12-29` are considered Bare key types.
  pub struct Date {
  pub:
    // Source position of the `Date` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Date`. Used by `str()`.
    text string
  }

  // DateTime is the data representation of a TOML date-time type (`YYYY-MM-DDTHH:MM:SS.milli`).
  // DateTime types can appear only as values in TOML documents.
  pub struct DateTime {
  pub:
    // Date of `DateTime`. Used by `str()`.
    date Date
    // Source position of the `DateTime` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `DateTime`. Used by `str()`.
    text string
    // Time of `DateTime`. Used by `str()`.
    time Time
  }

  // EOF is the data representation of the end of the TOML document.
  pub struct EOF {
  pub:
    // Source position of the `EOF` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
  }

  // Null is used in sumtype checks as a "default" value when nothing else is possible.
  pub struct Null {
  pub:
    // Source position of the `Null` syntax node, used when locating it in the original input. Null is used in sumtype checks as a "default" value when nothing else is possible.
    pos token.Pos
    // Text of `Null`. Used by `str()`.
    text string
  }

  // Number is the data representation of a TOML number type (`25 = 5e2`).
  // Number types can appear both as keys and values in TOML documents.
  // Number can be integers, floats, infinite, NaN - they can have exponents (`5e2`) and be sign prefixed (`+2`).
  pub struct Number {
  pub:
    // Source position of the `Number` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Number`. Used by `str()` and `i64()`.
    text string
  }

  // Quoted is the data representation of a TOML quoted type (`"quoted-key" = "I'm a quoted value"`).
  // Quoted types can appear both as keys and values in TOML documents.
  pub struct Quoted {
  pub:
    // Whether `Quoted` is multiline. Used by `str()`.
    is_multiline bool
    // Source position of the `Quoted` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Quote of `Quoted`. Used by `str()`.
    quote u8
    // Text of `Quoted`. Used by `str()`.
    text string
  }

  // Root represents the root structure of any parsed TOML text snippet or file.
  pub struct Root {
  pub:
    // Comments of `Root`. Iterate over `obj.comments` or inspect `obj.comments.len` before indexing.
    comments []Comment

    // User input configuration
    input input.Config
    // Table of `Root`. Used by `str()`.
    table Value
  }

  // Time is the data representation of a TOML time type (`HH:MM:SS.milli`).
  // Time types can appear only as values in TOML documents.
  pub struct Time {
  pub:
    // Starting offset within the data described by `Time`. Used by `str()`.
    offset int
    // Source position of the `Time` syntax node, used when locating it in the original input. Used by `str()`.
    pos token.Pos
    // Text of `Time`. Used by `str()`.
    text string
  }

  // DateTimeType is a sumtype representing all possible date types
  // found in a TOML document.
  pub type DateTimeType

  // Key is a sumtype representing all types of keys that
  // can be found in a TOML document.
  pub type Key

  // Value is a sumtype representing all possible value types
  // found in a TOML document.
  pub type Value
