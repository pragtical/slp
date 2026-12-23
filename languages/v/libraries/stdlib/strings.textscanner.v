// Use `import strings.textscanner` for textscanner support. The module provides `new` and `TextScanner`.
module textscanner

  // back goes back one character from the current scanner position.
  pub fn (s TextScanner) back()

  // back_n goes back `n` characters from the current scanner position.
  pub fn (s TextScanner) back_n(n int)

  // current returns the current character code from the input text.
  // current returns `-1` at the start of the input text.
  // Note: after `c := ts.next()`, `ts.current()` will also return `c`.
  pub fn (s TextScanner) current() int

  // free frees all allocated resources.
  pub fn (s TextScanner) free()

  // goto_end has the same effect as `for ts.next() != -1 {}`.
  // i.e. after calling .goto_end(), the scanner will be at
  // the end of the input text. Further .next() calls will
  // return -1, unless you go back.
  pub fn (s TextScanner) goto_end()

  // next returns the next character code from the input text.
  // next returns `-1` if it can't reach the next character.
  // next advances the scanner position.
  pub fn (s TextScanner) next() int

  // peek returns the *next* character code from the input text.
  // peek returns `-1` if it can't peek the next character.
  // unlike `next()`, `peek()` does not change the state of the scanner.
  pub fn (s TextScanner) peek() int

  // peek_back returns the *previous* character code from the input text.
  // peek_back returns `-1` if it can't peek the previous character.
  // unlike `back()`, `peek_back()` does not change the state of the scanner.
  pub fn (s TextScanner) peek_back() int

  // peek_back_n returns the character code from the input text at position - `n`.
  // peek_back_n returns `-1` if it can't peek `n` characters back.
  // ts.peek_back_n(0) == ts.current()
  // ts.peek_back_n(1) == ts.peek_back()
  pub fn (s TextScanner) peek_back_n(n int) int

  // peek_n returns the character code from the input text at position + `n`.
  // peek_n returns `-1` if it can't peek `n` characters ahead.
  // ts.peek_n(0) == ts.current() .
  // ts.peek_n(1) == ts.peek() .
  pub fn (s TextScanner) peek_n(n int) int

  // peek_n_u8 returns the character code from the input text, at position + `n`,
  // as a byte/u8.
  // Note: peek_n_u8 returns `0`, if it can't peek the next character.
  // Note: use `peek_n()`, instead of `peek_n_u8()`, if your input itself can
  // legitimately contain bytes with value `0`.
  pub fn (s TextScanner) peek_n_u8(n int) u8

  // peek_u8 returns the *next* character code from the input text, as a byte/u8.
  // unlike `next()`, `peek_u8()` does not change the state of the scanner.
  // Note: peek_u8 returns `0`, if it can't peek the next character.
  // Note: use `peek()`, instead of `peek_u8()`, if your input itself can
  // legitimately contain bytes with value `0`.
  pub fn (s TextScanner) peek_u8() u8

  // remaining returns how many characters remain from current position.
  pub fn (s TextScanner) remaining() int

  // reset resets the internal state of the scanner.
  // After calling .reset(), .next() will start reading
  // again from the start of the input text.
  pub fn (s TextScanner) reset()

  // skip skips one character ahead; `skip()` is slightly faster than `.next()`.
  // `skip()` does not return a result.
  pub fn (s TextScanner) skip()

  // skip_n skips ahead `n` characters, stopping at the end of the input.
  pub fn (s TextScanner) skip_n(n int)

  // skip_whitespace advances the scanner pass any space characters in the input.
  pub fn (s TextScanner) skip_whitespace()

  // new returns a stack allocated instance of TextScanner.
  pub fn new(input string) TextScanner

  // TextScanner simplifies writing small scanners/parsers.
  // It helps by providing safe methods to scan texts character by character, peek for the next characters, go back, etc.
  pub struct TextScanner {
  pub:
    // Ilen of `TextScanner`. Used by `remaining()` and `next()`.
    ilen int
    // Input of `TextScanner`. Used by `free()` and `next()`.
    input string

    // current position; pos is *always* kept in [0,ilen]
    pos int
  }
