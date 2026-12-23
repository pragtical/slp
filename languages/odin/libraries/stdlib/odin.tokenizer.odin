import "core:odin/tokenizer"

// Use `import "core:odin/tokenizer"` for tokenizer support. The module provides `advance_rune`, `default_error_handler`, `digit_val` and `error`.
package odin_tokenizer
  // Advance rune for `odin.tokenizer`. Updates `t.ch`, `t.line_count` and `t.line_offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L181)
  advance_rune :: proc(t: ^Tokenizer)
  // Default error handler for `odin.tokenizer`. Usage: `odin_tokenizer.default_error_handler(pos, msg, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L140)
  default_error_handler :: proc(pos: Pos, msg: string, args: ..any)
  // Digit value for `odin.tokenizer`. Usage: `odin_tokenizer.digit_val(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L443)
  digit_val :: proc(r: rune) -> int
  // Error for `odin.tokenizer`. Updates `t.error_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L146)
  error :: proc(t: ^Tokenizer, offset: int, msg: string, args: ..any)
  // Init for `odin.tokenizer`. Updates `t.ch`, `t.err` and `t.error_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L100)
  init :: proc(t: ^Tokenizer, src: string, path: string, err: Error_Handler = default_error_handler)
  // Test whether the input is assignment operator under the rules of `odin.tokenizer`.
  is_assignment_operator :: proc(kind: Token_Kind) -> bool
  // Test whether the input is digit under the rules of `odin.tokenizer`.
  is_digit :: proc(r: rune) -> bool
  // Test whether the input is keyword under the rules of `odin.tokenizer`.
  is_keyword :: proc(kind: Token_Kind) -> bool
  // Test whether the input is letter under the rules of `odin.tokenizer`.
  is_letter :: proc(r: rune) -> bool
  // Test whether the input is literal under the rules of `odin.tokenizer`.
  is_literal :: proc(kind: Token_Kind) -> bool
  // Test whether the input is newline under the rules of `odin.tokenizer`. Returns `tok.kind == .Semicolon && tok.text == "\n"`.
  is_newline :: proc(tok: Token) -> bool
  // Test whether the input is operator under the rules of `odin.tokenizer`.
  is_operator :: proc(kind: Token_Kind) -> bool
  // Keyword hash for `odin.tokenizer`. Usage: `odin_tokenizer.keyword_hash(text)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L64)
  keyword_hash :: proc(text: string) -> u32
  // Keyword lut init for `odin.tokenizer`. When `lut == nil`, returns `false`. Requires `max_keyword_size > 1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L72)
  keyword_lut_init :: proc(lut: ^Keyword_LUT) -> bool
  // Peek byte for `odin.tokenizer`. Usage: `odin_tokenizer.peek_byte(t, offset)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L206)
  peek_byte :: proc(t: ^Tokenizer, offset := 0) -> byte
  // Peek rune for `odin.tokenizer`. Usage: `odin_tokenizer.peek_rune(t, offset)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L201)
  peek_rune :: proc(t: ^Tokenizer, offset := 0) -> rune
  // Position compare for `odin.tokenizer`. When `lhs.offset != rhs.offset`, returns `-1 if (lhs.offset < rhs.offset) else +1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/token.odin#L18)
  pos_compare :: proc(lhs, rhs: Pos) -> int
  // Read rune from the input.
  read_rune :: proc(t: ^Tokenizer, offset := 0) -> (rune, int)
  // Scan for `odin.tokenizer`. Updates `t.insert_semicolon`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L681)
  scan :: proc(t: ^Tokenizer) -> Token
  // Consume comment from the `odin.tokenizer` input.
  scan_comment :: proc(t: ^Tokenizer) -> string
  // Consume escape from the `odin.tokenizer` input.
  scan_escape :: proc(t: ^Tokenizer) -> bool
  // Consume file tag from the `odin.tokenizer` input.
  scan_file_tag :: proc(t: ^Tokenizer) -> string
  // Consume identifier from the `odin.tokenizer` input.
  scan_identifier :: proc(t: ^Tokenizer) -> string
  // Consume number from the `odin.tokenizer` input.
  scan_number :: proc(t: ^Tokenizer, seen_decimal_point: bool) -> (Token_Kind, string)
  // Consume raw string from the `odin.tokenizer` input.
  scan_raw_string :: proc(t: ^Tokenizer) -> string
  // Consume rune from the `odin.tokenizer` input.
  scan_rune :: proc(t: ^Tokenizer) -> string
  // Consume string from the `odin.tokenizer` input.
  scan_string :: proc(t: ^Tokenizer, quote: rune) -> string
  // Skip whitespace for `odin.tokenizer`. Usage: `odin_tokenizer.skip_whitespace(t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/tokenizer/tokenizer.odin#L213)
  skip_whitespace :: proc(t: ^Tokenizer)
  // Convert the input to string.
  to_string :: proc(kind: Token_Kind) -> string
  // Convert token to string.
  token_to_string :: proc(tok: Token) -> string
