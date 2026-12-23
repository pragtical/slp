/// Typst operations available through `str.`.
#let str = (

  /// The length of the string in UTF-8 encoded bytes.
  #let len() = int

  /// Extracts the first grapheme cluster of the string.
  #let first(default: default) = str

  /// Extracts the last grapheme cluster of the string.
  #let last(default: default) = str

  /// Extracts the first grapheme cluster after the specified index. Returns the default value if the index is out of bounds or fails with an error if no default value was specified.
  #let at(index, default: default) = value

  /// Extracts a substring of the string. Fails with an error if the start or end index is out of bounds.
  #let slice(start, end, count: count) = str

  /// Returns the grapheme clusters of the string as an array of substrings.
  #let clusters() = array

  /// Returns the Unicode codepoints of the string as an array of substrings.
  #let codepoints() = array

  /// Converts a character into its corresponding code point.
  /// ```typst
  /// #"a".to-unicode() \
  /// #("a\u{0300}"
  /// .codepoints()
  /// .map(str.to-unicode))
  /// ```
  #let to-unicode(character) = int

  /// Converts a unicode code point into its corresponding string.
  /// ```typst
  /// #str.from-unicode(97)
  /// ```
  #let from-unicode(value) = str

  /// Normalizes the string to the given Unicode normal form.
  #let normalize(form: form) = str

  /// Whether the string contains the specified pattern.
  #let contains(pattern) = bool

  /// Whether the string starts with the specified pattern.
  #let starts-with(pattern) = bool

  /// Whether the string ends with the specified pattern.
  #let ends-with(pattern) = bool

  /// Searches for the specified pattern in the string and returns the first match as a string or `{none}` if there is no match.
  #let find(pattern) = value

  /// Searches for the specified pattern in the string and returns the index of the first match as an integer or `{none}` if there is no match.
  #let position(pattern) = value

  /// Searches for the specified pattern in the string and returns a dictionary with details about the first match or `{none}` if there is no match.
  #let match(pattern) = value

  /// Searches for the specified pattern in the string and returns an array of dictionaries with details about all matches. For details about the returned dictionaries, see @str.match[above].
  /// ```typst
  /// #"Day by Day.".matches("Day")
  /// ```
  #let matches(pattern) = array

  /// Replace at most `count` occurrences of the given pattern with a replacement string or function (beginning from the start). If no count is given, all occurrences are replaced.
  #let replace(pattern, replacement, count: count) = str

  /// Removes matches of a pattern from one or both sides of the string, once or repeatedly and returns the resulting string.
  #let trim(pattern, at: at, repeat: repeat) = str

  /// Splits a string at matches of a specified pattern and returns an array of the resulting parts.
  #let split(pattern) = array

  /// Reverses the string.
  /// ```typst
  /// #"Pirate flag: 🏴‍☠️".rev()
  /// ```
  #let rev() = str

)
