import "core:text/scanner"

// Use `import "core:text/scanner"` for scanner support. The module provides `error`, `errorf`, `init` and `next`.
package text_scanner
  // Error for `text.scanner`. Updates `s.error_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/scanner/scanner.odin#L231)
  error :: proc(s: ^Scanner, msg: string)
  // Errorf for `text.scanner`. Delegates to `error(s, fmt.tprintf(format, ..args))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/scanner/scanner.odin#L254)
  errorf :: proc(s: ^Scanner, format: string, args: ..any)

  // init initializes a scanner with a new source and returns itself. error_count is set to 0, flags is set to Odin_Like_Tokens, whitespace is set to Odin_Whitespace
  init :: proc(s: ^Scanner, src: string, filename := "") -> ^Scanner

  // next reads and returns the next Unicode character. It returns EOF at the end of the source. next does not update the Scanner's pos field. Use 'position(s)' to get the current position
  next :: proc(s: ^Scanner) -> rune

  // peek returns the next Unicode character in the source without advancing the scanner It returns EOF if the scanner's position is at least the last character of the source if n > 0, it call next n times and return the nth Unicode character and then restore the Scanner's state
  peek :: proc(s: ^Scanner, n := 0) -> (ch: rune)

  // peek returns the next token in the source It returns EOF if the scanner's position is at least the last character of the source if n > 0, it call next n times and return the nth token and then restore the Scanner's state
  peek_token :: proc(s: ^Scanner, n := 0) -> (tok: rune)

  // position returns the position of the character immediately after the character or token returns by the previous call to next or scan Use the Scanner's position field for the most recently scanned token position
  position :: proc(s: ^Scanner) -> Position

  // position_is_valid reports where the position is valid
  position_is_valid :: proc(pos: Position) -> bool
  // Convert position to string. The allocator determines the lifetime of the returned storage.
  position_to_string :: proc(pos: Position, allocator := context.temp_allocator) -> string

  // scan reads the next token or Unicode character from source and returns it It only recognizes tokens for which the respective flag that is set It returns EOF at the end of the source It reports Scanner errors by calling s.error, if not nil; otherwise it will print the error message to os.stderr
  scan :: proc(s: ^Scanner) -> (tok: rune)

  // token_string returns a printable string for a token or Unicode character By default, it uses the context.temp_allocator to produce the string
  token_string :: proc(tok: rune, allocator: runtime.Allocator) -> string

  // token_text returns the string of the most recently scanned token
  token_text :: proc(s: ^Scanner) -> string
