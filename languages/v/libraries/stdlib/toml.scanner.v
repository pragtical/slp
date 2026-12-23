// Use `import toml.scanner` for scanner support. The module provides `new_scanner`, `new_simple`, `new_simple_file` and `new_simple_text`.
module scanner
  // Digit extras constant used by `toml.scanner`. Refer to the named constant so the value follows the selected target.
  pub const digit_extras
  // End of text in `toml.scanner`, defined as `u32(~0)`.
  pub const end_of_text

  // at returns the *current* character code from the input text.
  // at returns `end_of_text` if it can't get the current character.
  // unlike `next()`, `at()` does not change the state of the scanner.
  pub fn (s Scanner) at() u32

  // excerpt returns a string excerpt of the input text centered
  // at `pos`. The `margin` argument defines how many chacters
  // on each side of `pos` is returned
  pub fn (s Scanner) excerpt(pos int, margin int) string

  // free frees all allocated resources.
  pub fn (s Scanner) free()

  // next returns the next character code from the input text.
  // next returns `end_of_text` if it can't reach the next character.
  pub fn (s Scanner) next() u32

  // peek returns the character code from the input text at position + `n`.
  // Negative offsets look behind the current position; out-of-range offsets return `end_of_text`.
  pub fn (s Scanner) peek(n int) u32

  // remaining returns how many characters remain in the text input.
  pub fn (s Scanner) remaining() int

  // reset resets the internal state of the scanner.
  pub fn (s Scanner) reset()

  // scan returns the next token from the input.
  pub fn (s Scanner) scan() !token.Token

  // skip skips one character ahead.
  pub fn (s Scanner) skip()

  // skip_n skips ahead `n` characters.
  // If the skip goes out of bounds from the length of `Scanner.text`,
  // the scanner position will be sat to the last character possible.
  pub fn (s Scanner) skip_n(n int)

  // state returns a read-only view of the scanner's internal state.
  pub fn (s Scanner) state() State

  // new_scanner returns a new *heap* allocated `Scanner` instance, based on the file in config.input.file_path,
  // or based on the text in config.input.text .
  pub fn new_scanner(config Config) !&Scanner

  // new_simple returns a new *stack* allocated `Scanner` instance.
  pub fn new_simple(config Config) !Scanner

  // new_simple_file returns a new *stack* allocated `Scanner` instance
  // ready for parsing TOML in file read from `path`.
  pub fn new_simple_file(path string) !Scanner

  // new_simple_text returns a new *stack* allocated `Scanner` instance
  // ready for parsing TOML in `text`.
  pub fn new_simple_text(text string) !Scanner

  // Config is used to configure a Scanner instance.
  // Only one of the fields `text` and `file_path` is allowed to be set at time of configuration.
  pub struct Config {
  pub:
    // Set input when constructing `Config`. Used by `new_scanner()` and `new_simple()`.
    input input.Config

    // if true, generate tokens for `\n`, ` `, `\t`, `\r` etc.
    tokenize_formatting bool
  }

  // Scanner contains the necessary fields for the state of the scan process.
  // the task the scanner does is also referred to as "lexing" or "tokenizing".
  // The Scanner methods are based on much of the work in `vlib/strings/textscanner`.
  pub struct Scanner {
  pub:
    // Config of `Scanner`. Used by `scan()`.
    config Config

    // the input TOML text
    text string
  }

  // State is a read-only copy of the scanner's internal state.
  // See also `Scanner.state()`.
  pub struct State {
  pub:

    // current column number (x coordinate)
    col int

    // current line number (y coordinate)
    line_nr int

    // current flat/index position in the `text` field
    pos int
  }
