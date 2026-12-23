import "core:text/regex/tokenizer"

// Use `import "core:text/regex/tokenizer"` for tokenizer support. The module provides `advance_rune`, `init`, `peek_byte` and `scan`.
package regex_tokenizer
  // Advance rune for `text.regex.tokenizer`. When `t.error_state != nil`, returns `t.error_state`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/tokenizer/tokenizer.odin#L89)
  advance_rune :: proc(t: ^Tokenizer) -> (err: Error)
  // Init for `text.regex.tokenizer`. Updates `t.error_state`, `t.flags` and `t.src`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/tokenizer/tokenizer.odin#L76)
  init :: proc(t: ^Tokenizer, str: string, flags: common.Flags)
  // Peek byte for `text.regex.tokenizer`. Usage: `regex_tokenizer.peek_byte(t, offset)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/tokenizer/tokenizer.odin#L82)
  peek_byte :: proc(t: ^Tokenizer, offset := 0) -> byte
  // Scan for `text.regex.tokenizer`. Updates `t.error_state`, `t.held_token` and `t.last_token_kind`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/tokenizer/tokenizer.odin#L207)
  scan :: proc(t: ^Tokenizer) -> (token: Token)
  // Consume class from the `text.regex.tokenizer` input. Check `ok` before reading the other returned values.
  scan_class :: proc(t: ^Tokenizer) -> (str: string, ok: bool)
  // Consume comment from the `text.regex.tokenizer` input.
  scan_comment :: proc(t: ^Tokenizer)
  // Consume non capture group from the `text.regex.tokenizer` input.
  scan_non_capture_group :: proc(t: ^Tokenizer) -> bool
  // Consume non greedy from the `text.regex.tokenizer` input.
  scan_non_greedy :: proc(t: ^Tokenizer) -> bool
  // Consume repeat from the `text.regex.tokenizer` input. Check `ok` before reading the other returned values.
  scan_repeat :: proc(t: ^Tokenizer) -> (str: string, ok: bool)
