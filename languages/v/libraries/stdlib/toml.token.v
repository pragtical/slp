// Use `import toml.token` for token support. The module provides `Kind`, `Pos` and `Token`.
module token

  // Kind represents a logical type of entity found in any given TOML document.
  pub enum Kind

  // pos returns the exact position of a token in the input.
  pub fn (s Token) pos() Pos

  // Position represents a position in a TOML document.
  pub struct Pos {
  pub:

    // the column in the source where the token occurred
    col int

    // length of the literal in the source
    len int

    // the line number in the source where the token occurred
    line_nr int

    // the position of the token in scanner text
    pos int
  }

  // Token holds information about the current scan of bytes.
  pub struct Token {
  pub:

    // the column in the source where the token occurred
    col int

    // the token number/enum; for quick comparisons
    kind Kind

    // length of the literal
    len int

    // the line number in the source where the token occurred
    line_nr int

    // literal representation of the token
    lit string

    // the position of the token in scanner text
    pos int
  }
