// `parse_string(text)!` and `parse_file(path)!` read a strict INI dialect. Headers use `[section]`, including an empty section name; entries use `key = value` or `key : value`. Blank lines and full-line `;` or `#` comments are ignored. Duplicate sections or keys, keys before a header, missing separators, and unbalanced headers produce errors with line numbers. Values retain inline `;` and `#` characters.
module ini

  // encode renders sections in insertion order and keys in sorted order.
  // Names and values must use the single-line syntax accepted by parse_string;
  // surrounding whitespace is trimmed when the encoded text is parsed again.
  pub fn (s IniFile) encode() string

  // get returns the value for section/key, or none if absent.
  pub fn (s IniFile) get(section string, key string) ?string

  // get_or returns the value for section/key, or default if absent.
  pub fn (s IniFile) get_or(section string, key string, default string) string

  // sections returns section names in file order.
  pub fn (s IniFile) sections() []string

  // set stores value under section/key, creating the section on first use.
  pub fn (s IniFile) set(section string, key string, value string)

  // parse_file reads and parses the INI file at path.
  pub fn parse_file(path string) !IniFile

  // parse_string parses an INI document. Sections are `[name]` headers; entries
  // are `key = value` or `key : value`. Full-line `;`/`#` comments and blank
  // lines are skipped; keys before any section, duplicate sections/keys and
  // lines without a separator are errors. There are intentionally no inline
  // comments, so values like URLs with fragments survive intact.
  pub fn parse_string(s string) !IniFile

  // IniFile is a parsed INI document: ordered sections of key/value pairs.
  // It is the V-idiomatic equivalent of Python's `configparser`.
  pub struct IniFile {
  }
