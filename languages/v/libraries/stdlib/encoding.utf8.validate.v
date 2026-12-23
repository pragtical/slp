// Use `import encoding.utf8.validate` for validate support. The module provides `utf8_data` and `utf8_string`.
module validate

  // utf8_data returns true, if the given `data` block, with length `len` bytes, consists only of valid UTF-8 runes
  pub fn utf8_data(data &u8, len int) bool

  // utf8_string returns true, if the given string `s` consists only of valid UTF-8 runes
  pub fn utf8_string(s string) bool
