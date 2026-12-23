import "core:encoding/json"

// Use `import "core:encoding/json"` for JSON support. The module provides `advance_token`, `allow_token`, `clone_string` and `clone_value`.
package encoding_json
  // Advance token for `encoding.json`. Updates `p.prev_token`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L117)
  advance_token :: proc(p: ^Parser) -> (Token, Error)
  // Allow token for `encoding.json`. Usage: `encoding_json.allow_token(p, kind)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L125)
  allow_token :: proc(p: ^Parser, kind: Token_Kind) -> bool
  // Clone string for `encoding.json`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L394)
  clone_string :: proc(s: string, allocator: mem.Allocator, loc := #caller_location) -> (str: string, err: Error)
  // Clone value for `encoding.json`. Updates `context.allocator`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/types.odin#L121)
  clone_value :: proc(value: Value, allocator := context.allocator) -> Value
  // Destroy value for `encoding.json`. Updates `context.allocator`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/types.odin#L101)
  destroy_value :: proc(value: Value, allocator := context.allocator, loc := #caller_location)
  // Expect token for `encoding.json`. When `prev.kind == kind`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L146)
  expect_token :: proc(p: ^Parser, kind: Token_Kind) -> Error
  // Read token for `encoding_json`. Inspect `err` before consuming the other returned values.
  get_token :: proc(t: ^Tokenizer) -> (token: Token, err: Error)

  // NOTE(bill): is_valid will not check for duplicate keys
  is_valid :: proc(data: []byte, spec := DEFAULT_SPECIFICATION, parse_integers := false) -> bool
  // Test whether the input is valid number under the rules of `encoding.json`.
  is_valid_number :: proc(str: string, spec: Specification) -> bool
  // Test whether the input is valid string literal under the rules of `encoding.json`.
  is_valid_string_literal :: proc(str: string, spec: Specification) -> bool
  // Returns `make_parser_from_string(string(data), spec, parse_integers, allocator)`.
  make_parser_from_bytes :: proc(data: []byte, spec := DEFAULT_SPECIFICATION, parse_integers := false, allocator := context.allocator) -> Parser
  // Make parser from string for `encoding.json`. Requires `p.allocator.procedure != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L36)
  make_parser_from_string :: proc(data: string, spec := DEFAULT_SPECIFICATION, parse_integers := false, allocator := context.allocator) -> Parser
  // Make tokenizer for `encoding.json`. Usage: `encoding_json.make_tokenizer(data, spec, parse_integers)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/tokenizer.odin#L60)
  make_tokenizer :: proc(data: string, spec := DEFAULT_SPECIFICATION, parse_integers := false) -> Tokenizer

  // Struct field tags: `json:"name"` sets the key, `json:"-"` skips the field, and `omitempty` after the name (`json:",omitempty"` keeps the field's own name) leaves the field out when it is nil or empty: a nil pointer, procedure, `any`, `typeid` or union, or an empty string, slice, dynamic array, map or `bit_set`. Numbers, bools, enums, fixed arrays and structs are always written. With `pretty`, JSON5 and MJSON write a `jsoncomment:"text"` tag above its field as `//` lines.
  marshal :: proc(v: any, opt: Marshal_Options = {}, allocator := context.allocator, loc := #caller_location) -> (data: []byte, err: Marshal_Error)
  // Convert marshal to builder.
  marshal_to_builder :: proc(b: ^strings.Builder, v: any, opt: Marshal_Options = {}) -> Marshal_Error
  // Convert marshal to writer. Inspect `err` before consuming the other returned values.
  marshal_to_writer :: proc(w: io.Writer, v: any, opt: Marshal_Options = {}) -> (err: Marshal_Error)
  // Match for `encoding.json`. When `.Ignore_Key_Not_Found in flags`, returns `nil, .None`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/match.odin#L24)
  match :: proc(value: Value, args: ..Match_Key_Variant, flags: Match_Flags = nil) -> (found: Value, err: Match_Error)
  // Next rune for `encoding.json`. Updates `t.r`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/tokenizer.odin#L69)
  next_rune :: proc(t: ^Tokenizer) -> rune
  // Consume array from the `encoding.json` input. Check the parse error before using the result.
  parse_array :: proc(p: ^Parser, loc := #caller_location) -> (value: Value, err: Error)
  // Consume bytes from the `encoding.json` input. Returns `parse_string(string(data), spec, parse_integers, allocator, loc)`.
  parse_bytes :: proc(data: []byte, spec := DEFAULT_SPECIFICATION, parse_integers := false, allocator := context.allocator, loc := #caller_location) -> (Value, Error)
  // Consume colon from the `encoding.json` input. Check the parse error before using the result.
  parse_colon :: proc(p: ^Parser) -> (err: Error)
  // Consume comma from the `encoding.json` input.
  parse_comma :: proc(p: ^Parser) -> (do_break: bool)
  // Consume object from the `encoding.json` input. Check the parse error before using the result.
  parse_object :: proc(p: ^Parser, loc := #caller_location) -> (value: Value, err: Error)
  // Consume object body from the `encoding.json` input. Check the parse error before using the result.
  parse_object_body :: proc(p: ^Parser, end_token: Token_Kind, loc := #caller_location) -> (obj: Object, err: Error)
  // Consume object key from the `encoding.json` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_object_key :: proc(p: ^Parser, key_allocator: mem.Allocator, loc := #caller_location) -> (key: string, err: Error)
  // Consume string from the `encoding.json` input. The allocator determines the lifetime of the returned storage.
  parse_string :: proc(data: string, spec := DEFAULT_SPECIFICATION, parse_integers := false, allocator := context.allocator, loc := #caller_location) -> (Value, Error)
  // Consume value from the `encoding.json` input. Check the parse error before using the result.
  parse_value :: proc(p: ^Parser, loc := #caller_location) -> (value: Value, err: Error)

  // Registers a user-defined marshaler for a specific typeid
  register_user_marshaler :: proc(id: typeid, marshaler: User_Marshaler) -> Register_User_Marshaler_Error

  // Registers a user-defined unmarshaler for a specific `typeid`.
  register_user_unmarshaler :: proc(id: typeid, unmarshaler: User_Unmarshaler) -> Register_User_Unmarshaler_Error

  // Sets user-defined marshalers for custom json marshaling of specific types
  set_user_marshalers :: proc(m: ^map[typeid]User_Marshaler)

  // Sets user-defined unmarshalers for custom json unmarshaling of specific types
  set_user_unmarshalers :: proc(m: ^map[typeid]User_Unmarshaler)
  // Token end position for `encoding.json`. Updates `end.column`, `end.line` and `end.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/parser.odin#L104)
  token_end_pos :: proc(tok: Token) -> Pos
  // Returns `unmarshal_any(data, ptr, spec, allocator, flags)`.
  unmarshal :: proc(data: []byte, ptr: ^$T, spec := DEFAULT_SPECIFICATION, allocator := context.allocator, flags := Unmarshal_Flags{}) -> Unmarshal_Error
  // Unmarshal any for `encoding.json`. When `v == nil || v.id == nil`, returns `.Invalid_Parameter`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/unmarshal.odin#L153)
  unmarshal_any :: proc(data: []byte, v: any, spec := DEFAULT_SPECIFICATION, allocator := context.allocator, flags := Unmarshal_Flags{}) -> Unmarshal_Error
  // Returns `unmarshal_any(transmute([]byte)data, ptr, spec, allocator, flags)`.
  unmarshal_string :: proc(data: string, ptr: ^$T, spec := DEFAULT_SPECIFICATION, allocator := context.allocator, flags := Unmarshal_Flags{}) -> Unmarshal_Error
  // Unmarshal value for `encoding.json`. When `unmarshaler != nil`, returns `unmarshaler(p, v)`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/unmarshal.odin#L681)
  unmarshal_value :: proc(p: ^Parser, v: any, flags := Unmarshal_Flags{}) -> (err: Unmarshal_Error)

  // Formats value `v` back into an equivalent JSON string, and returns the result as a `string`.
  unparse :: proc(v: Value, opt: Marshal_Options = {}, allocator := context.allocator, loc := #caller_location) -> (data: string, err: Unparse_Error)

  // Formats value `v` back into an equivalent JSON string, and writes it into `b`.
  unparse_to_builder :: proc(b: ^strings.Builder, v: Value, opt: Marshal_Options = {}) -> Unparse_Error

  // Formats value `v` back into an equivalent JSON string, and writes it into `w`.
  unparse_to_writer :: proc(w: io.Writer, value: Value, opt: Marshal_Options = {}) -> Unparse_Error

  // IMPORTANT NOTE(bill): unquote_string assumes a mostly valid string
  unquote_string :: proc(token: Token, spec: Specification, allocator := context.allocator, loc := #caller_location) -> (value: string, err: Error)
  // Validate array for `encoding.json`. Updates `p.depth`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/validator.odin#L73)
  validate_array :: proc(p: ^Parser) -> bool
  // Validate object for `encoding.json`. Usage: `encoding_json.validate_object(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/validator.odin#L59)
  validate_object :: proc(p: ^Parser) -> bool
  // Validate object body for `encoding.json`. When `p.depth > MAX_DEPTH`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/validator.odin#L36)
  validate_object_body :: proc(p: ^Parser, end_token: Token_Kind) -> bool
  // Validate object key for `encoding.json`. Usage: `encoding_json.validate_object_key(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/validator.odin#L24)
  validate_object_key :: proc(p: ^Parser) -> bool
  // Validate value for `encoding.json`. When `token_error(p) != nil`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/json/validator.odin#L101)
  validate_value :: proc(p: ^Parser) -> bool

  // Writes rune `r` to `w`, encoding and escaping it, according to the syntax rules of JSON.
  write_json_escaped_rune :: proc(w: io.Writer, r: rune) -> io.Error

  // Writes string `str` to `w`, encoding and escaping the string's runes, according to the syntax rules of JSON.
  write_quoted_json_string :: proc(w: io.Writer, str: string) -> io.Error
