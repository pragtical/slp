use ascii;

// Import `ascii` to use these exported functions.
export namespace ascii {

  // Returns true if an ASCII character is a letter.
  export fn isalpha(c: rune) bool;

  // Returns true if an ASCII character is uppercase.
  export fn isupper(c: rune) bool;

  // Returns true if an ASCII character is lowercase.
  export fn islower(c: rune) bool;

  // Returns true if an ASCII character is a digit.
  export fn isdigit(c: rune) bool;

  // Returns true if an ASCII character is a hexadecimal digit.
  export fn isxdigit(c: rune) bool;

  // Returns true if an ASCII character is a white-space character -
  // one of '\f', '\n', '\r', '\t', '\v', ' '.
  export fn isspace(c: rune) bool;

  // Returns true if an ASCII character is punctuation.
  export fn ispunct(c: rune) bool;

  // Returns true if an ASCII character is alphanumeric.
  export fn isalnum(c: rune) bool;

  // Returns true if an ASCII character is printable.
  export fn isprint(c: rune) bool;

  // Returns true if an ASCII character is any printable character other than
  // space.
  export fn isgraph(c: rune) bool;

  // Returns true if an ASCII character is a control character.
  export fn iscntrl(c: rune) bool;

  // Returns true if a rune is a space or a tab.
  export fn isblank(c: rune) bool;

  // Returns the uppercase form of an ASCII character, or the original character
  // if it was not a lowercase letter (or was not ASCII).
  export fn toupper(c: rune) rune;

  // Returns the lowercase form of an ASCII character, or the original character
  // if it was not an uppercase letter (or was not ASCII).
  export fn tolower(c: rune) rune;

  // Converts all ASCII uppercase characters in a string to their lowercase
  // representation, returning a new string. The return value must be freed by the
  // caller.
  export fn strlower(s: str) (str | nomem);

  // Converts all ASCII uppercase characters in a string to their lowercase
  // representation, returning a new string. The new string data is stored in the
  // supplied buffer (overwriting any existing contents). The buffer is permitted
  // to exactly overlap the string. This function will return nomem if the
  // buffer's capacity is too small to fit the entire string.
  export fn strlower_buf(s: str, buf: []u8) (str | nomem);

  // Converts all ASCII lowercase characters in a string to their uppercase
  // representation, returning a new string. The return value must be freed by the
  // caller.
  export fn strupper(s: str) (str | nomem);

  // Converts all ASCII lowercase characters in a string to their uppercase
  // representation, returning a new string. The new string data is stored in the
  // supplied buffer (overwriting any existing contents). The buffer is permitted
  // to exactly overlap the string. This function will return nomem if the
  // buffer's capacity is too small to fit the entire string.
  export fn strupper_buf(s: str, buf: []u8) (str | nomem);

  // Compares two strings by their sort order, treating all ASCII capital letters
  // as their lowercase counterpart (i.e. an ASCII-case-insensitive comparison is
  // performed). Zero is returned if the strings are equal, a negative value if a
  // is less than b, or a positive value if a is greater than b.
  export fn strcasecmp(a: str, b: str) int;

  // Returns true if a rune is a valid ASCII character.
  export fn valid(c: rune) bool;

  // Returns true if all runes in a string are valid ASCII characters.
  export fn validstr(s: str) bool;

}
