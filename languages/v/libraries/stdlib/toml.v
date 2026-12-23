// `toml` is a fully fledged TOML v1.0.0 compatible parser written in pure V. The module is tested against the official compliance tests.
module toml
  // Null constant used by `toml`. Refer to the named constant so the value follows the selected target.
  pub const null

  // array returns `Any` as an array.
  pub fn (s Any) array() []Any

  // as_map returns `Any` as a map (TOML table).
  pub fn (s Any) as_map() map[string]Any

  // as_strings returns the contents of the array
  // as `[]string`
  pub fn (s Any) as_strings() []string

  // bool returns `Any` as a boolean.
  pub fn (s Any) bool() bool

  // date returns `Any` as a `toml.Date` struct.
  pub fn (s Any) date() Date

  // datetime returns `Any` as a `toml.DateTime` struct.
  pub fn (s Any) datetime() DateTime

  // default_to returns `value` if `a Any` is `Null`.
  // This can be used to set default values when retrieving
  // values. E.g.: `toml_doc.value('wrong.key').default_to(123).int()`
  pub fn (s Any) default_to(value Any) Any

  // f32 returns `Any` as a 32-bit float.
  pub fn (s Any) f32() f32

  // f64 returns `Any` as a 64-bit float.
  pub fn (s Any) f64() f64

  // i64 returns `Any` as a 64-bit integer, or zero for an unsigned value outside its range.
  pub fn (s Any) i64() i64

  // int returns `Any` as an integer, or zero for an integer outside its range.
  pub fn (s Any) int() int

  // reflect returns `T` with `T.<field>`'s value set to the
  // value of any 1st level TOML key by the same name.
  pub fn (s Any) reflect() T

  // string returns `Any` as a string.
  pub fn (s Any) string() string

  // time returns `Any` as a `toml.Time` struct.
  pub fn (s Any) time() Time

  // to_toml returns the contents of the array
  // as a TOML encoded `string`.
  pub fn (s Any) to_toml() string

  // u64 returns `Any` as a 64-bit unsigned integer, or zero for a negative integer.
  pub fn (s Any) u64() u64

  // value queries a value from the `Any` type.
  // `key` supports a small query syntax scheme:
  // Maps can be queried in "dotted" form e.g. `a.b.c`.
  // quoted keys are supported as `a."b.c"` or `a.'b.c'`.
  // Arrays can be queried with `a[0].b[1].[2]`.
  pub fn (s Any) value(key string) Any

  // value_opt queries a value from the current element's tree. Returns an error
  // if the key is not valid or there is no value for the key.
  pub fn (s Any) value_opt(key string) !Any

  // str returns the RFC 3339 date-only string representation.
  pub fn (s Date) str() string

  // str returns the RFC 3339 string representation of the datetime.
  pub fn (s DateTime) str() string

  // decode decodes a TOML `string` into the target struct type `T`.
  pub fn (s Doc) decode() !T

  // reflect returns `T` with `T.<field>`'s value set to the
  // value of any 1st level TOML key by the same name.
  pub fn (s Doc) reflect() T

  // to_any converts the `Doc` to toml.Any type.
  pub fn (s Doc) to_any() Any

  // value queries a value from the TOML document.
  // `key` supports a small query syntax scheme:
  // Maps can be queried in "dotted" form e.g. `a.b.c`.
  // quoted keys are supported as `a."b.c"` or `a.'b.c'`.
  // Arrays can be queried with `a[0].b[1].[2]`.
  pub fn (s Doc) value(key string) Any

  // value_opt queries a value from the TOML document. Returns an error if the
  // key is not valid or there is no value for the key.
  pub fn (s Doc) value_opt(key string) !Any

  // str returns the RFC 3339 time-only string representation.
  pub fn (s Time) str() string

  // as_strings returns the contents of the map
  // as `map[string]string`
  pub fn (s mapAny) as_strings() map[string]string

  // to_inline_toml returns the contents of the map
  // as an inline table encoded TOML `string`.
  pub fn (s mapAny) to_inline_toml() string

  // to_toml returns the contents of the map
  // as a TOML encoded `string`.
  pub fn (s mapAny) to_toml() string

  // value queries a value from the map.
  // `key` supports a small query syntax scheme:
  // Maps can be queried in "dotted" form e.g. `a.b.c`.
  // quoted keys are supported as `a."b.c"` or `a.'b.c'`.
  // Arrays can be queried with `a[0].b[1].[2]`.
  pub fn (s mapAny) value(key string) Any

  // ast_to_any converts `from` ast.Value to toml.Any value.
  pub fn ast_to_any(value ast.Value) Any

  // decode decodes a TOML `string` into the target type `T`.
  // If `T` has a custom `.from_toml()` method, it will be used instead of the default.
  pub fn decode(toml_txt string) !T

  // encode encodes the type `T` into a TOML string.
  // If `T` has a custom `.to_toml()` method, it will be used instead of the default.
  pub fn encode(typ T) string

  // parse_dotted_key converts `key` string to an array of strings.
  // parse_dotted_key preserves strings delimited by both `"` and `'`.
  pub fn parse_dotted_key(key string) ![]string

  // parse_file parses the TOML file in `path`.
  pub fn parse_file(path string) !Doc

  // parse_text parses the TOML document provided in `text`.
  pub fn parse_text(text string) !Doc

  // Config is used to configure the toml parser.
  // Only one of the fields `text` or `file_path`, is allowed to be set at time of configuration.
  pub struct Config {
  pub:

    // '/path/to/file.toml'
    file_path string
    // Controls parse comments for `Config`.
    parse_comments bool

    // TOML text
    text string
  }

  // Date is the representation of an RFC 3339 date-only string.
  pub struct Date {
  pub:
    // Date of `Date`. Used by `str()`.
    date string
  }

  // DateTime is the representation of an RFC 3339 datetime string.
  pub struct DateTime {
  pub:
    // Datetime of `DateTime`. Used by `str()`.
    datetime string
  }

  // Doc is a representation of a TOML document.
  // A document can be constructed from a `string` buffer or from a file path
  pub struct Doc {
  pub:
    // AST referenced by `Doc`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `to_any()` and `value()`.
    ast &ast.Root
  }

  // Null is used in sumtype checks as a "default" value when nothing else is possible.
  pub struct Null {
  }

  // Time is the representation of an RFC 3339 time-only string.
  pub struct Time {
  pub:
    // Time of `Time`. Used by `str()`.
    time string
  }

  // Pretty much all the same builtin types as the `json2.Any` type plus `DateTime`,`Date`,`Time`
  pub type Any
