import std/strutils

## Search, split, join and transform strings. Import `std/strutils` for helpers such as `splitLines` and `strip`.
module strutils

  ## Checks whether or not character `c` is alphabetical.
  func isAlphaAscii*(c: char): bool

  ## Checks whether or not `c` is alphanumeric.
  func isAlphaNumeric*(c: char): bool

  ## Checks whether or not `c` is a number.
  func isDigit*(c: char): bool

  ## Checks whether or not `c` is a whitespace character.
  func isSpaceAscii*(c: char): bool

  ## Checks whether or not `c` is a lower case character.
  func isLowerAscii*(c: char): bool

  ## Checks whether or not `c` is an upper case character.
  func isUpperAscii*(c: char): bool

  ## Returns the lower case version of character `c`.
  func toLowerAscii*(c: char): char

  ## Converts string `s` into lower case.
  func toLowerAscii*(s: string): string

  ## Converts character `c` into upper case.
  func toUpperAscii*(c: char): char

  ## Converts string `s` into upper case.
  func toUpperAscii*(s: string): string

  ## Converts the first character of string `s` into upper case.
  func capitalizeAscii*(s: string): string

  ## Normalizes the string `s` as a Nim identifier.
  func nimIdentNormalize*(s: string): string

  ## Normalizes the string `s`.
  func normalize*(s: string): string

  ## Compares two strings in a case insensitive manner. Returns:
  func cmpIgnoreCase*(a, b: string): int

  ## Semantically the same as `cmp(normalize(a), normalize(b))`. It is just optimized to not allocate temporary strings. This should NOT be used to compare Nim identifier names. Use `macros.eqIdent<macros.html#eqIdent,string,string>`_ for that.
  func cmpIgnoreStyle*(a, b: string): int

  ## Splits the string `s` into substrings using a single separator.
  iterator split*(s: string, sep: char, maxsplit: int = -1): string

  ## Splits the string `s` into substrings using a string separator.
  iterator split*(s: string, sep: string, maxsplit: int = -1): string

  ## Splits the string `s` into its containing lines.
  iterator splitLines*(s: string, keepEol = false): string

  ## Splits the string `s` at whitespace stripping leading and trailing whitespace if necessary. If `maxsplit` is specified and is positive, no more than `maxsplit` splits is made.
  iterator splitWhitespace*(s: string, maxsplit: int = -1): string
  ## Splits the string `s` into substrings using a single separator. `split(multiLineString) == @["first", "line", "second",`.
  func split*(s: string, sep: char, maxsplit: int = -1): seq[string]
  ## Splits the string `s` into substrings using a single separator. `split(multiLineString) == @["first", "line", "second",`.
  func split*(s: string, seps: set[char] = Whitespace, maxsplit: int = -1): seq[
  ## Splits the string `s` into substrings using a single separator. `split(multiLineString) == @["first", "line", "second",`.
  func split*(s: string, sep: string, maxsplit: int = -1): seq[string]
  ## Splits the string `s` into substrings from the right using a string separator. Works exactly the same as `split iterator <#split.i,string,char,int>`_ except in **reverse** order. `"a largely spaced sentence".rsplit(" ", maxsplit = 1) == @[`.
  func rsplit*(s: string, sep: char, maxsplit: int = -1): seq[string]
  ## Splits the string `s` into substrings from the right using a string separator. Works exactly the same as `split iterator <#split.i,string,char,int>`_ except in **reverse** order. `"a largely spaced sentence".rsplit(" ", maxsplit = 1) == @[`.
  func rsplit*(s: string, sep: string, maxsplit: int = -1): seq[string]
  ## Splits the string `s` into its containing lines. `splitLines(multiLineString) ==`.
  func splitLines*(s: string, keepEol = false): seq[string]
  ## Splits the string `s` at whitespace stripping leading and trailing whitespace if necessary. If `maxsplit` is specified and is positive, no more than `maxsplit` splits is made.
  func splitWhitespace*(s: string, maxsplit: int = -1): seq[string]

  ## Converts `x` into its binary representation.
  func toBin*(x: BiggestInt, len: Positive): string

  ## Converts `x` into its octal representation.
  func toOct*(x: BiggestInt, len: Positive): string

  ## Converts `x` to its hexadecimal representation.
  func toHex*(x: T, len: Positive): string

  ## Shortcut for `toHex(x, T.sizeof * 2)`
  func toHex*(x: T): string

  ## Converts a bytes string to its hexadecimal representation.
  func toHex*(s: string): string

  ## Converts a character `c` to its octal representation.
  func toOctal*(c: char): string

  ## Parses a binary integer value from a string `s`.
  func fromBin*(s: string): T

  ## Parses an octal integer value from a string `s`.
  func fromOct*(s: string): T

  ## Parses a hex integer value from a string `s`.
  func fromHex*(s: string): T
  ## Converts `x` to its decimal representation. `intToStr(1984) == "1984"`.
  func intToStr*(x: int, minchars: Positive = 1): string

  ## Parses a decimal integer value contained in `s`.
  func parseInt*(s: string): int
  ## Parses a decimal integer value contained in `s`.
  func parseBiggestInt*(s: string): BiggestInt

  ## Parses a decimal unsigned integer value contained in `s`.
  func parseUInt*(s: string): uint
  ## Parses a decimal unsigned integer value contained in `s`.
  func parseBiggestUInt*(s: string): BiggestUInt

  ## Parses a decimal floating point value contained in `s`.
  func parseFloat*(s: string): float

  ## Parses a binary integer value contained in `s`.
  func parseBinInt*(s: string): int

  ## Parses an octal integer value contained in `s`.
  func parseOctInt*(s: string): int

  ## Parses a hexadecimal integer value contained in `s`.
  func parseHexInt*(s: string): int

  ## Converts hex-encoded string to byte string, e.g.:
  func parseHexStr*(s: string): string

  ## Parses a value into a `bool`.
  func parseBool*(s: string): bool

  ## Parses an enum `T`. This errors at compile time, if the given enum type contains multiple fields with the same string value.
  func parseEnum*(s: string): T

  ## Parses an enum `T`. This errors at compile time, if the given enum type contains multiple fields with the same string value.
  func parseEnum*(s: string, default: T): T

  ## Returns a string of length `count` consisting only of the character `c`.
  func repeat*(c: char, count: Natural): string

  ## Returns string `s` concatenated `n` times.
  func repeat*(s: string, n: Natural): string

  ## Returns a string with `n` space characters. You can use this func to left align strings.
  func spaces*(n: Natural): string
  ## Aligns a string `s` with `padding`, so that it is of length `count`. `align("abc", 4) == " abc"`.
  func align*(s: string, count: Natural, padding = ' '): string

  ## Left-Aligns a string `s` with `padding`, so that it is of length `count`.
  func alignLeft*(s: string, count: Natural, padding = ' '): string
  ## Return the contents of `s` centered in a string `width` long using `fillChar` (default: space) as padding. `a.center(2) == "foo"`.
  func center*(s: string, width: int, fillChar: char = ' '): string
  ## Indents each line in `s` by `count` amount of `padding`. `indent(multiLineString, 4) ==`.
  func indent*(s: string, count: Natural, padding: string = " "): string

  ## Returns the amount of indentation all lines of `s` have in common, ignoring lines that consist only of whitespace.
  func indentation*(s: string): Natural
  ## Unindents each line in `s` by `count` amount of `padding`. The only difference between this and the `unindent func<#unindent,string,Natural,string>`_ is that this by default only cuts off the amount of indentation that all lines of `s` share as opposed to all indentation. It only supports spaces as padding.
  func dedent*(s: string, count: Natural = indentation(s)): string

  ## Deletes the items `s[slice]`, raising `IndexDefect` if the slice contains elements out of range.
  func delete*(s: var string, slice: Slice[int])
  ## Deletes the items `s[slice]`, raising `IndexDefect` if the slice contains elements out of range.
  func delete*(s: var string, first, last: int)

  ## Returns true if `s` starts with character `prefix`.
  func startsWith*(s: string, prefix: char): bool

  ## Returns true if `s` starts with string `prefix`.
  func startsWith*(s, prefix: string): bool

  ## Returns true if `s` ends with `suffix`.
  func endsWith*(s: string, suffix: char): bool

  ## Returns true if `s` ends with `suffix`.
  func endsWith*(s, suffix: string): bool
  ## Returns true if `s` continues with `substr` at position `start`. `a.continuesWith("ca", 4) == true`.
  func continuesWith*(s, substr: string, start: Natural): bool
  ## Removes all characters from `chars` from the start of the string `s` (in-place).
  func removePrefix*(s: var string, chars: set[char] = Newlines)
  ## Removes all characters from `chars` from the start of the string `s` (in-place).
  func removePrefix*(s: var string, c: char)
  ## Removes all characters from `chars` from the start of the string `s` (in-place).
  func removePrefix*(s: var string, prefix: string)
  ## Removes all characters from `chars` from the end of the string `s` (in-place).
  func removeSuffix*(s: var string, chars: set[char] = Newlines)
  ## Removes all characters from `chars` from the end of the string `s` (in-place).
  func removeSuffix*(s: var string, c: char)
  ## Removes all characters from `chars` from the end of the string `s` (in-place).
  func removeSuffix*(s: var string, suffix: string)

  ## Adds a separator to `dest` only if its length is bigger than `startLen`.
  func addSep*(dest: var string, sep = ", ", startLen: Natural = 0)

  ## Returns true if every character of `s` is in the set `theSet`.
  func allCharsInSet*(s: string, theSet: set[char]): bool

  ## Returns the index of the first item in `possibilities` which starts with `s`, if not ambiguous.
  func abbrev*(s: string, possibilities: openArray[string]): int
  ## Converts all elements in the container `a` to strings using `$`, and concatenates them with `sep`. `join(["A", "B", "Conclusion"], " -> ") == "A -> B -> Conclusion"`.
  func join*(a: openArray[string], sep: string = ""): string

  ## Converts all elements in the container `a` to strings using `$`, and concatenates them with `sep`.
  proc join*(a: openArray[T], sep: string = ""): string
  ## Initializes table `a` for efficient search of substring `sub`.
  func initSkipTable*(a: var SkipTable, sub: string)
  ## Initializes table `a` for efficient search of substring `sub`.
  func initSkipTable*(sub: string): SkipTable
  ## Searches for `sub` in `s` inside range `start..last` using preprocessed table `a`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func find*(a: SkipTable, s, sub: string, start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` using preprocessed table `a`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func find*(s: string, sub: char, start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` using preprocessed table `a`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func find*(s: string, chars: set[char], start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` using preprocessed table `a`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func find*(s, sub: string, start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` (both ends included) in reverse -- starting at high indexes and moving lower to the first character or `start`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func rfind*(s: string, sub: char, start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` (both ends included) in reverse -- starting at high indexes and moving lower to the first character or `start`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func rfind*(s: string, chars: set[char], start: Natural = 0, last = -1): int
  ## Searches for `sub` in `s` inside range `start..last` (both ends included) in reverse -- starting at high indexes and moving lower to the first character or `start`. If `last` is unspecified, it defaults to `s.high` (the last element).
  func rfind*(s, sub: string, start: Natural = 0, last = -1): int

  ## Counts the occurrences of the character `sub` in the string `s`.
  func count*(s: string, sub: char): int
  ## Counts the occurrences of the character `sub` in the string `s`.
  func count*(s: string, subs: set[char]): int
  ## Counts the occurrences of the character `sub` in the string `s`.
  func count*(s: string, sub: string, overlapping: bool = false): int

  ## Returns the number of lines in the string `s`.
  func countLines*(s: string): int

  ## Same as `find(s, sub) >= 0`.
  func contains*(s, sub: string): bool

  ## Same as `find(s, chars) >= 0`.
  func contains*(s: string, chars: set[char]): bool
  ## Replaces every occurrence of the string `sub` in `s` with the string `by`.
  func replace*(s, sub: string, by = ""): string
  ## Replaces every occurrence of the string `sub` in `s` with the string `by`.
  func replace*(s: string, sub, by: char): string
  ## Replaces every occurrence of the string `sub` in `s` with the string `by`.
  func replaceWord*(s, sub: string, by = ""): string

  ## Same as `replace<#replace,string,string,string>`_, but specialized for doing multiple replacements in a single pass through the input string.
  func multiReplace*(s: string, replacements: varargs[(string, string)]): string

  ## Performs multiple character replacements in a single pass through the input.
  func multiReplace*(s: openArray[char]; replacements: varargs[(set[char], char)]): string
  ## Inserts the separator `sep` after `digits` characters (default: 3) from right to left. `insertSep("1000000") == "1_000_000"`.
  func insertSep*(s: string, sep = '_', digits = 3): string
  ## Escapes a string `s`.
  func escape*(s: string, prefix = "\"", suffix = "\""): string
  ## Unescapes a string `s`.
  func unescape*(s: string, prefix = "\"", suffix = "\""): string

  ## Returns true if `s` is a valid identifier.
  func validIdentifier*(s: string): bool

  ## Trim trailing zeros from a formatted floating point value `x` (must be declared as `var`).
  func trimZeros*(x: var string; decimalSep = '.')
  ## The same as `add(s, formatstr % a)`, but more efficient.
  func addf*(s: var string, formatstr: string, a: varargs[string, `$`])
  ## This is the same as `formatstr % a` (see `% func<#%25,string,openArray[string]>`_) except that it supports auto stringification.
  func format*(formatstr: string, a: varargs[string, `$`]): string

  ## Strips one of these suffixes from `s` in-place: `\r, \n, \r\n, \f, \v` (at most once instance). For example, can be useful in conjunction with `osproc.execCmdEx`. aka: `chomp`:idx:
  func stripLineEnd*(s: var string)
  ## Tokenizes the string `s` into substrings.
  iterator tokenize*(s: string, seps: set[char] = Whitespace): tuple[
  ## Checks if `s` is empty or consists entirely of whitespace characters.
  func isEmptyOrWhitespace*(s: string): bool
