// Use `import json2` for json2 support. The module provides `Json5TokenKind`, `TokenKind`, `decode` and `decode_any`.
module json2

  // null is an instance of the Null type, to ease comparisons with it.
  pub const null

  // Json5TokenKind identifies the kind of a JSON5 token.
  pub enum Json5TokenKind

  // TokenKind identifies the kind of a JSON token.
  pub enum TokenKind

  // as_array uses `Any` as an array.
  pub fn (s Any) as_array() []Any

  // as_map uses `Any` as a map.
  pub fn (s Any) as_map() map[string]Any

  // as_map_of_strings converts `Any` maps and arrays into maps of string values.
  pub fn (s Any) as_map_of_strings() map[string]string

  // bool uses `Any` as a bool.
  pub fn (s Any) bool() bool

  // f32 uses `Any` as a 32-bit float.
  pub fn (s Any) f32() f32

  // f64 uses `Any` as a 64-bit float.
  pub fn (s Any) f64() f64

  // i16 uses `Any` as a 16-bit integer.
  pub fn (s Any) i16() i16

  // i32 uses `Any` as a 32-bit integer.
  pub fn (s Any) i32() i32

  // i64 uses `Any` as a 64-bit integer.
  pub fn (s Any) i64() i64

  // i8 uses `Any` as a 16-bit integer.
  pub fn (s Any) i8() i8

  // int uses `Any` as an integer.
  pub fn (s Any) int() int

  // json_str returns the JSON string representation of the `Any` type.
  pub fn (s Any) json_str() string

  // str returns the string representation of the `Any` type. Use the `json_str` method.
  // If you want to use the escaped str() version of the `Any` type.
  pub fn (s Any) str() string

  // to_time uses `Any` as a time.Time.
  pub fn (s Any) to_time() !time.Time

  // u16 uses `Any` as a 16-bit unsigned integer.
  pub fn (s Any) u16() u16

  // u32 uses `Any` as a 32-bit unsigned integer.
  pub fn (s Any) u32() u32

  // u64 uses `Any` as a 64-bit unsigned integer.
  pub fn (s Any) u64() u64

  // u8 uses `Any` as a 8-bit unsigned integer.
  pub fn (s Any) u8() u8

  // decode decodes the document into `T`. It is the method form of the
  // package-level `decode` and shares its attribute and hook support.
  pub fn (s Doc) decode() !T

  // get queries a value and returns an option, so `none` distinguishes a missing
  // key from an explicit `null`.
  pub fn (s Doc) get(key string) ?Any

  // reflect sets the fields of `T` from the matching document keys, leaving
  // absent fields at their default value. Fields are matched by name or by a
  // `@[json: 'name']` attribute. Unlike `decode`, a key that cannot be decoded
  // into its field is silently skipped instead of reported, so a partially
  // matching document still fills in what it can.
  pub fn (s Doc) reflect() T

  // str returns the document rendered in the dialect it was parsed with.
  pub fn (s Doc) str() string

  // to_any returns the document root as a dynamic value.
  pub fn (s Doc) to_any() Any

  // value queries a value with a small path syntax: dots separate object keys,
  // brackets index arrays, and a key that contains a dot can be quoted, as in
  // `a."b.c"`. Returns `Null` when the path does not resolve.
  pub fn (s Doc) value(key string) Any

  // value_opt queries a value and returns an error when the path does not
  // resolve, instead of `Null`.
  pub fn (s Doc) value_opt(key string) !Any

  // next returns the next token, decoding string and identifier escapes and skipping trivia.
  pub fn (s Json5Scanner) next() !Json5Token

  // from_json_null implements a custom decoder for json2
  pub fn (s Null) from_json_null()

  // to_json implements a custom encoder for json2
  pub fn (s Null) to_json() string

  // is_index reports whether the step indexes an array.
  pub fn (s PathStep) is_index() bool

  // str returns the step in path syntax.
  pub fn (s PathStep) str() string

  // free releases the reader scanner's internal buffer.
  pub fn (s ReaderScanner) free()

  // next returns the next JSON token from the reader-backed scanner.
  pub fn (s ReaderScanner) next() !Token

  // next returns the next JSON token from the in-memory scanner.
  pub fn (s Scanner) next() !Token

  // full_col returns the full column information which includes the length.
  pub fn (s Token) full_col() int

  // is_eof reports whether the token marks the end of the JSON stream.
  pub fn (s Token) is_eof() bool

  // literal returns the token contents as a string.
  pub fn (s Token) literal() string

  // str returns the JSON string representation of the `map[string]Any` type.
  pub fn (s mapAny) str() string

  // decode decodes a JSON string into a specified type.
  // By default, decoding is lenient. Use `strict: true` for strict type conversion
  // and `json5: true` to accept JSON5 syntax.
  // Use decode_standard to avoid generating JSON5 decoding code for the target type.
  // Input nested deeper than 512 array/object levels errors. Recursive Any values are
  // additionally limited to 256 containers.
  pub fn decode(val string, params DecoderOptions) !T

  // decode_any converts a dynamic value into T using the existing JSON decoder.
  pub fn decode_any(value Any, params DecoderOptions) !T

  // decode_file reads and decodes a JSON or JSON5 document into T.
  pub fn decode_file(path string, params DecoderOptions) !T

  // decode_reuse decodes with the same options and validation as decode, reusing
  // buffer's token allocation and growing it during validation instead of counting
  // values in a separate pass. Returned values remain valid when buffer is reused,
  // including after an error. The caller must provide exclusive access to buffer.
  // Input nested deeper than 512 array/object levels errors. Recursive Any values are
  // additionally limited to 256 containers.
  pub fn decode_reuse(val string, mut buffer DecodeBuffer, params DecoderOptions) !T

  // decode_standard decodes standard JSON into a specified type without generating
  // JSON5 decoding code. It is lenient by default; use `strict: true` for strict
  // type conversion. The `json5` option is ignored; JSON5 syntax is always rejected.
  // Input nested deeper than 512 array/object levels errors. Recursive Any values are
  // additionally limited to 256 containers.
  pub fn decode_standard(val string, params DecoderOptions) !T

  // encode encodes a value as JSON, or JSON5 with `json5: true`.
  pub fn encode(val T, config EncoderOptions) string

  // encode_append appends the JSON representation of val to destination, preserving
  // its existing bytes and reusing its capacity. Clear destination before calling
  // to replace its contents. The caller owns the buffer and must not mutate it from
  // another thread during encoding or pass a value that aliases its storage.
  pub fn encode_append(val T, mut destination []u8, config EncoderOptions)

  // map_from converts a struct to a map of Any.
  pub fn map_from(t T) map[string]Any

  // new_doc wraps an already parsed `Any` tree.
  pub fn new_doc(root Any, params DecoderOptions) Doc

  // new_json5_scanner creates a Json5Scanner over `text`, dropping a leading byte order mark.
  pub fn new_json5_scanner(text string) &Json5Scanner

  // new_reader_scanner creates an iterative scanner that reads JSON tokens from an io.Reader.
  pub fn new_reader_scanner(config ReaderScannerConfig) &ReaderScanner

  // new_scanner creates an iterative scanner for an in-memory JSON string.
  pub fn new_scanner(text string) Scanner

  // new_scanner_from_bytes creates an iterative scanner for an in-memory JSON byte slice.
  pub fn new_scanner_from_bytes(text []u8) Scanner

  // parse parses JSON into a dynamic Any value. Set `json5: true` for JSON5 syntax.
  // Dynamic values deeper than 256 array/object levels return a JsonDecodeError.
  pub fn parse(text string, params DecoderOptions) !Any

  // parse_file reads a JSON or JSON5 document with path lookup. Dynamic values deeper
  // than 256 array/object levels return a JsonDecodeError.
  pub fn parse_file(path string, params DecoderOptions) !Doc

  // parse_path splits a lookup path into steps. Quoted segments keep any dots
  // they contain, so `a."b.c"` addresses the key `b.c` inside the object `a`.
  //
  // The path is walked with an explicit index rather than a state machine, which
  // keeps the "flush the pending key" logic in one place.
  pub fn parse_path(path string) ![]PathStep

  // parse_text parses a JSON or JSON5 document with path lookup. Dynamic values deeper
  // than 256 array/object levels return a JsonDecodeError.
  pub fn parse_text(text string, params DecoderOptions) !Doc

  // resolve_path walks steps through value, returning null when a step does not resolve.
  pub fn resolve_path(value Any, steps []PathStep) Any

  // implements decoding json true/false
  pub interface BooleanDecoder

  // implements encoding json, this is not validated so implementations must be correct
  pub interface JsonEncoder

  // implements decoding json null
  pub interface NullDecoder

  // implements decoding json numbers, e.g. -1.234e23
  pub interface NumberDecoder

  // implements decoding json strings, e.g. "hello, \u2164!"
  pub interface StringDecoder

  // ValueDecoder lets a type decode a whole JSON or JSON5 value as a dynamic tree.
  pub interface ValueDecoder

  // DecodeBuffer retains token storage between decode_reuse calls. Give each
  // concurrent or reentrant decoding operation its own buffer. It never retains
  // the input or decoded values; its capacity grows with the largest token count.
  // Create independent buffers with DecodeBuffer{}; do not copy a buffer after
  // decoding has retained storage in it, including after a decoding error.
  pub struct DecodeBuffer {
  }

  // DecoderOptions provides options for JSON decoding.
  // By default, decoding is lenient. Use `strict: true` for strict type conversion
  // and `json5: true` to accept JSON5 syntax.
  pub struct DecoderOptions {
  pub:

    // json5 accepts JSON5 comments, keys, strings, trailing commas and numbers.
    json5 bool

    // In strict mode, quoted strings are not accepted as numbers.
    // For example, '"123"' will fail to decode as int in strict mode,
    // but will succeed in default mode.
    // Strict mode also requires a fixed size array to get a JSON array with exactly
    // as many elements. By default, `null` or missing trailing elements keep their
    // default values, and extra elements are ignored.
    // Strict mode also rejects `null` for a value that is not an option. By default,
    // like in the removed `json` module, `null` is the zero value of a number, bool,
    // string, enum or time, an empty array or map, and a nested struct with its
    // default field values.
    strict bool
  }

  // Doc is a parsed JSON document. Use `value`, `value_opt` or `decode` to read
  // from it.
  pub struct Doc {
  pub:
    // Root of `Doc`. Used by `to_any()` and `str()`.
    root Any
  }

  // EncoderOptions provides a list of options for encoding
  pub struct EncoderOptions {
  pub:
    // Controls enum as int for `EncoderOptions`. Example initializer: `enum_as_int: true`.
    enum_as_int bool
    // Controls escape unicode for `EncoderOptions`. Example initializer: `escape_unicode: true`.
    escape_unicode bool
    // Set indent string when constructing `EncoderOptions`. Defaults to `' '`.
    indent_string string

    // json5 permits JSON5 output, including Infinity and NaN.
    json5 bool

    // legacy_layout, with `prettify: true`, lays the output out like `encode_pretty`
    // of the removed `json` module: members indented with tabs, a tab after each
    // key, and array elements on one line, separated by `, `.
    legacy_layout bool
    // Set newline string when constructing `EncoderOptions`. Defaults to `'\n'`.
    newline_string string
    // Controls prettify for `EncoderOptions`. Example initializer: `prettify: true`.
    prettify bool

    // These formatting options apply only when json5 is true.
    single_quotes bool

    // time_as_unix encodes a `time.Time` as its Unix timestamp in seconds, like the
    // removed `json` module did, instead of an RFC 3339 string.
    time_as_unix bool
    // Controls trailing commas for `EncoderOptions`. Pass to `json2.encode()` and `json2.encode_append()`.
    trailing_commas bool
    // Controls unquoted keys for `EncoderOptions`. Pass to `json2.encode()` and `json2.encode_append()`.
    unquoted_keys bool
  }

  // Json5Pos is a location inside the scanned text.
  pub struct Json5Pos {
  pub:
    // Column of `Json5Pos`. Json5Pos is a location inside the scanned text.
    col int
    // Line of `Json5Pos`. Json5Pos is a location inside the scanned text.
    line int
  }

  // Json5Scanner tokenizes JSON5 text. Whitespace and comments are treated as trivia
  // and skipped; every other token is reported to the caller.
  pub struct Json5Scanner {
  pub:
    // Text of `Json5Scanner`. Used by `next()`.
    text []rune
  }

  // Json5Token is a single lexical unit produced by the Json5Scanner.
  pub struct Json5Token {
  pub:
    // Kind of `Json5Token`. Example initializer: `kind: .eof`.
    kind Json5TokenKind

    // Token length in source bytes, before decoding escapes.
    length int

    // Decoded value for strings and identifiers, raw source text otherwise.
    lit string
    // Position of `Json5Token`. Returned by `json2.Json5Scanner.next()`.
    pos Json5Pos
  }
  // Represents JSON decode error in `json2`. Inspect `character`, `line` and `message` on an instance.
  pub struct JsonDecodeError {
  pub:
    // Character of `JsonDecodeError`. Example initializer: `character: 1`.
    character int
    // Line of `JsonDecodeError`. Example initializer: `line: 1`.
    line int
    // Message of `JsonDecodeError`. Example initializer: `message: 'empty string'`.
    message string
  }

  // JsonScanError describes a tokenization error reported by the iterative scanner APIs.
  pub struct JsonScanError {
  pub:
    // Character of `JsonScanError`. JsonScanError describes a tokenization error reported by the iterative scanner APIs.
    character int
    // Line of `JsonScanError`. JsonScanError describes a tokenization error reported by the iterative scanner APIs.
    line int
    // Message of `JsonScanError`. JsonScanError describes a tokenization error reported by the iterative scanner APIs.
    message string
  }

  // Null is a simple representation of the `null` value in JSON.
  pub struct Null {
  }

  // PathStep is one element of a parsed lookup path: either an object key or an
  // array index.
  pub struct PathStep {
  pub:
    // Position of this `PathStep` entry in its containing sequence. Example initializer: `index: 0`. Used by `is_index()` and `str()`.
    index int
    // Lookup key identifying the entry in `PathStep`. Example initializer: `key: 'a'`. Used by `str()`.
    key string
  }

  // ReaderScanner tokenizes JSON incrementally from any io.Reader.
  pub struct ReaderScanner {
  }

  // ReaderScannerConfig configures a reader-backed JSON scanner.
  pub struct ReaderScannerConfig {
  pub:

    // Defaults to `128 * 1024` when omitted from the `ReaderScannerConfig` initializer.
    buffer_size int
    // Set reader when constructing `ReaderScannerConfig`. Used by `new_reader_scanner()`.
    reader io.Reader
  }

  // Scanner tokenizes JSON from an in-memory string or byte slice.
  pub struct Scanner {
  }
  // Represents token in `json2`. Returned by `json2.ReaderScanner.next()` and `json2.Scanner.next()`.
  pub struct Token {
  pub:

    // the column in the source where the token occurred
    col int

    // the token number/enum; for quick comparisons
    kind TokenKind

    // the line in the source where the token occurred
    line int

    // literal representation of the token
    lit []u8
  }
  // Represents any in `json2`. Pass to `json2.decode_any()` and `json2.new_doc()`.
  pub type Any
