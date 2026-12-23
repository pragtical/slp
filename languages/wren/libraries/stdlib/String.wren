// A string is an immutable array of bytes. Strings usually store text, in which case the bytes are the UTF-8 encoding of the text's code points. But you can put any kind of byte values in there you want, including null bytes or invalid UTF-8.
class String {
  // Creates a new string containing the UTF-8 encoding of `codePoint`.
  // @return String
  static fromCodePoint(codePoint) {}

  // Creates a new string containing the single byte `byte`.
  // @return String
  static fromByte(byte) {}

  // Gets a `Sequence` that can be used to access the raw bytes of the string and ignore any UTF-8 encoding. In addition to the normal sequence methods, the returned object also has a subscript operator that can be used to directly index bytes.
  bytes {}

  // Gets a `Sequence` that can be used to access the UTF-8 decode code points of the string *as numbers*. Iteration and subscripting work similar to the string itself. The difference is that instead of returning single-character strings, this returns the numeric code point values.
  codePoints {}

  // Checks if `other` is a substring of the string.
  // @return Bool
  contains(other) {}

  // Returns the number of code points in the string. Since UTF-8 is a variable-length encoding, this requires iterating over the entire string, which is relatively slow.
  // @return Num
  count {}

  // Checks if the string ends with `suffix`.
  // @return Bool
  endsWith(suffix) {}

  // Returns the index of the first byte matching `search` in the string or `-1` if `search` was not found.
  // @return Num
  indexOf(search) {}

  // Returns the index of the first byte matching `search` in the string or `-1` if `search` was not found, starting at byte offset `start`. The `start` offset can also be negative, which will be offset relative to end of the string instead. Searches forward, from the offset to the end of the string.
  // @return Num
  indexOf(search, start) {}

  // Implements the [iterator protocol][] for iterating over the *code points* in the string:
  iterate(iterator) {}

  // Implements the [iterator protocol][] for iterating over the *code points* in the string:
  iteratorValue(iterator) {}

  // Returns a new string with all occurrences of `old` replaced with `swap`.
  // @return String
  replace(old, swap) {}

  // Returns a list of one or more strings separated by `separator`.
  // @return List
  split(separator) {}

  // Checks if the string starts with `prefix`.
  // @return Bool
  startsWith(prefix) {}

  // Returns a new string with whitespace removed from the beginning and end of this string. "Whitespace" is space, tab, carriage return, and line feed characters.
  // @return String
  trim() {}

  // Returns a new string with all code points in `chars` removed from the beginning and end of this string.
  // @return String
  trim(chars) {}

  // Like `trim()` but only removes from the end of the string.
  // @return String
  trimEnd() {}

  // Like `trim()` but only removes from the end of the string.
  // @return String
  trimEnd(chars) {}

  // Like `trim()` but only removes from the beginning of the string.
  // @return String
  trimStart() {}

  // Like `trim()` but only removes from the beginning of the string.
  // @return String
  trimStart(chars) {}
}
