// Use `import toml.parser` for parser support. The module provides `new_parser`, `Config` and `Parser`.
module parser
  // All formatting constant used by `toml.parser`. Refer to the named constant so the value follows the selected target.
  pub const all_formatting
  // Keys and space formatting constant used by `toml.parser`. Refer to the named constant so the value follows the selected target.
  pub const keys_and_space_formatting
  // Space formatting constant used by `toml.parser`. Refer to the named constant so the value follows the selected target.
  pub const space_formatting

  // str returns the dotted key as a string.
  pub fn (s DottedKey) str() string

  // allocate_in_table allocates all tables in "dotted" `key` (`a.b.c`) in `table`.
  // As in a table header, a segment before the last that names an array of tables
  // selects its last table, but the last segment must name a table: `[[a]]` followed
  // by `[a]` redeclares `a`.
  pub fn (s Parser) allocate_in_table(mut table map[string]ast.Value, key DottedKey) !

  // allocate_table allocates all tables in "dotted" `key` (`a.b.c`) in the *root* table.
  pub fn (s Parser) allocate_table(key DottedKey) !

  // array parses next tokens into an array of `ast.Value`s.
  pub fn (s Parser) array() ![]ast.Value

  // array_of_tables parses next tokens into an array of `ast.Value`s.
  pub fn (s Parser) array_of_tables(mut table map[string]ast.Value) !

  // array_of_tables_contents parses next tokens into an array of `ast.Value`s.
  pub fn (s Parser) array_of_tables_contents() ![]ast.Value

  // bare parse and returns an `ast.Bare` type.
  pub fn (s Parser) bare() !ast.Bare

  // boolean parse and returns an `ast.Bool` type.
  pub fn (s Parser) boolean() !ast.Bool

  // comment returns an `ast.Comment` type.
  pub fn (s Parser) comment() ast.Comment

  // date parse and returns an `ast.Date` type.
  pub fn (s Parser) date() !ast.Date

  // date_time parses dates and time in RFC 3339 format.
  // https://datatracker.ietf.org/doc/html/rfc3339
  pub fn (s Parser) date_time() !ast.DateTimeType

  // dotted_key returns a string of the next tokens parsed as
  // sub/nested/path keys (e.g. `a.b.c`). In TOML, this form of key is referred to as a "dotted" key.
  pub fn (s Parser) dotted_key() !DottedKey

  // dotted_key_value parse and returns a pair `DottedKey` and `ast.Value` type.
  // see also `key()` and `value()`
  pub fn (s Parser) dotted_key_value() !(DottedKey, ast.Value)

  // double_array_of_tables parses next tokens into an array of tables of arrays of `ast.Value`s...
  pub fn (s Parser) double_array_of_tables(mut table map[string]ast.Value) !

  // double_array_of_tables_contents parses one nested table body into a one-element value array.
  // The following array-of-tables header remains available to the caller.
  pub fn (s Parser) double_array_of_tables_contents(target_key DottedKey) ![]ast.Value

  // eof returns an `ast.EOF` type.
  pub fn (s Parser) eof() ast.EOF

  // find_array_of_tables returns an array if found in the root table based on the parser's
  // last encountered "Array Of Tables" key.
  // If the state key does not exist find_array_in_table will return an error.
  pub fn (s Parser) find_array_of_tables() ![]ast.Value

  // find_in_table returns a shared reference to the dotted-key table within table.
  // Missing segments are allocated, and the returned heap header shares their storage.
  pub fn (s Parser) find_in_table(mut table map[string]ast.Value, key DottedKey) !&map[string]ast.Value

  // find_sub_table returns a shared reference to a subtable relative to the current root table.
  // Missing dotted-key segments are allocated before the reference is returned.
  pub fn (s Parser) find_sub_table(key DottedKey) !&map[string]ast.Value

  // find_table returns a shared reference to the current root table, allocating missing segments.
  // The returned heap header shares table storage without borrowing an inline value's address.
  pub fn (s Parser) find_table() !&map[string]ast.Value

  // init initializes the parser.
  pub fn (s Parser) init() !

  // inline_table parses next tokens into a map of `ast.Value`s.
  // The V map type is corresponding to a "table" in TOML.
  // Nested inline tables and arrays recurse through here, so the work around the recursive
  // calls is done by `@[noinline]` helpers: every level of nesting must keep a small stack frame.
  pub fn (s Parser) inline_table(mut tbl map[string]ast.Value) !

  // key parse and returns an `ast.Key` type.
  // Keys are the token(s) appearing before an assignment operator (=).
  pub fn (s Parser) key() !ast.Key

  // key_value parse and returns a pair `ast.Key` and `ast.Value` type.
  // see also `key()` and `value()`
  pub fn (s Parser) key_value() !(ast.Key, ast.Value)

  // number parse and returns an `ast.Number` type.
  pub fn (s Parser) number() ast.Number

  // number_or_date parse and returns an `ast.Value` type as
  // one of [`ast.Date`, `ast.Time`, `ast.DateTime`, `ast.Number`]
  pub fn (s Parser) number_or_date() !ast.Value

  // parse starts parsing the input and returns the root
  // of the generated AST.
  pub fn (s Parser) parse() !&ast.Root

  // quoted parse and returns an `ast.Quoted` type.
  pub fn (s Parser) quoted() ast.Quoted

  // root_table parses next tokens into the root map of `ast.Value`s.
  // The V `map` type is corresponding to a "table" in TOML.
  pub fn (s Parser) root_table() !

  // sub_table_key returns the logic parts of a dotted key (`a.b.c`) for
  // use with the `find_sub_table` method.
  pub fn (s Parser) sub_table_key(key DottedKey) (DottedKey, DottedKey)

  // table_contents parses next tokens into a map of `ast.Value`s.
  // The V `map` type is corresponding to a "table" in TOML.
  pub fn (s Parser) table_contents(mut tbl map[string]ast.Value) !

  // time parse and returns an `ast.Time` type.
  pub fn (s Parser) time() !ast.Time

  // undo_special_case_01 reverts an operation needed for a few special case / edge case tests to pass.
  // See:
  // https://github.com/toml-lang/toml-test/blob/576db852/tests/invalid/table/array-implicit.toml
  // https://github.com/toml-lang/toml-test/blob/229ce2e/tests/valid/table/array-implicit-and-explicit-after.toml
  // https://github.com/toml-lang/toml-test/blob/229ce2e/tests/valid/array/open-parent-table.toml
  pub fn (s Parser) undo_special_case_01(dotted_key DottedKey)

  // value parse and returns an `ast.Value` type.
  // values are the token(s) appearing after an assignment operator (=).
  pub fn (s Parser) value() !ast.Value

  // new_parser returns a new, stack allocated, `Parser`.
  pub fn new_parser(config Config) Parser

  // Config is used to configure a Parser instance.
  // `run_checks` is used to en- or disable running of the strict `checker.Checker` type checks.
  // `decode_values` is used to en- or disable decoding of values with the `decoder.Decoder`.
  pub struct Config {
  pub:

    // Defaults to `true` when omitted from the `Config` initializer.
    decode_values bool

    // Defaults to `true` when omitted from the `Config` initializer.
    run_checks bool
    // Set scanner when constructing `Config`. Defaults to `unsafe { nil }`. Used by `new_parser()`.
    scanner &scanner.Scanner
  }

  // Parser contains the necessary fields for keeping the state of the parsing process.
  pub struct Parser {
  pub:
    // Config of `Parser`. Used by `key()`.
    config Config
  }
