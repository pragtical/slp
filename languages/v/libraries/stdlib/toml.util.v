// Use `import toml.util` for util support. The module provides `is_ascii_control_character`, `is_illegal_ascii_control_character`, `is_key_char` and `printdbg`.
module util

  // is_ascii_control_character returns true if `byte_char` is an ASCII control character.
  pub fn is_ascii_control_character(byte_char u8) bool

  // is_illegal_ascii_control_character returns true if a `byte_char` ASCII control character
  // is considered "illegal" in TOML .
  pub fn is_illegal_ascii_control_character(byte_char u8) bool

  // is_key_char returns true if the given u8 is a valid key character.
  pub fn is_key_char(c u8) bool

  // printdbg is a utility function for displaying a key:pair error message
  // when `-d trace_toml` is passed to the compiler.
  pub fn printdbg(id string, message string)
