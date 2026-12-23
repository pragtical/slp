import std/parseutils

## This module contains helpers for parsing tokens, numbers, integers, floats, identifiers, etc.
module parseutils

  ## Parses a binary number and stores its value in ``number``.
  proc parseBin*(s: openArray[char], number: var T, maxLen = 0): int

  ## Parses an octal number and stores its value in ``number``.
  proc parseOct*(s: openArray[char], number: var T, maxLen = 0): int

  ## Parses a hexadecimal number and stores its value in ``number``.
  proc parseHex*(s: openArray[char], number: var T, maxLen = 0): int

  ## Parses an identifier and stores it in ``ident``. Returns the number of the parsed characters or 0 in case of an error. If error, the value of `ident` is not changed.
  proc parseIdent*(s: openArray[char], ident: var string): int

  ## Parses an identifier and returns it or an empty string in case of an error.
  proc parseIdent*(s: openArray[char]): string

  ## Parses a single character, stores it in `c` and returns 1. In case of error (if start >= s.len) it returns 0 and the value of `c` is unchanged.
  proc parseChar*(s: openArray[char], c: var char): int

  ## Skips the whitespace starting at ``s[start]``. Returns the number of skipped characters.
  proc skipWhitespace*(s: openArray[char]): int

  ## Skips the `token` starting at ``s[start]``. Returns the length of `token` or 0 if there was no `token` at ``s[start]``.
  proc skip*(s, token: openArray[char]): int

  ## Same as `skip` but case is ignored for token matching.
  proc skipIgnoreCase*(s, token: openArray[char]): int

  ## Skips all characters until one char from the set `until` is found or the end is reached. Returns number of characters skipped.
  proc skipUntil*(s: openArray[char], until: set[char]): int

  ## Skips all characters until the char `until` is found or the end is reached. Returns number of characters skipped.
  proc skipUntil*(s: openArray[char], until: char): int

  ## Skips all characters while one char from the set `toSkip` is found. Returns number of characters skipped.
  proc skipWhile*(s: openArray[char], toSkip: set[char]): int

  ## Parses a token and stores it in ``token``. Returns the number of the parsed characters or 0 in case of an error. A token consists of the characters notin `until`.
  proc parseUntil*(s: openArray[char], token: var string, until: set[char]): int

  ## Parses a token and stores it in ``token``. Returns the number of the parsed characters or 0 in case of an error. A token consists of any character that is not the `until` character.
  proc parseUntil*(s: openArray[char], token: var string, until: char): int

  ## Parses a token and stores it in ``token``. Returns the number of the parsed characters or 0 in case of an error. A token consists of any character that comes before the `until`  token.
  proc parseUntil*(s: openArray[char], token: var string, until: string): int

  ## Parses a token and stores it in ``token``. Returns the number of the parsed characters or 0 in case of an error. A token consists of the characters in `validChars`.
  proc parseWhile*(s: openArray[char], token: var string, validChars: set[char]): int

  ## Finds the first occurrence of ``first``, then returns everything from there up to ``second`` (if ``second`` is '\0', then ``first`` is used).
  proc captureBetween*(s: openArray[char], first: char, second = '\0'): string
  ## Parses an integer starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there is no integer. `ValueError` is raised if the parsed integer is out of the valid range. `parseBiggestInt("9223372036854775807", res) == 19`.
  proc parseBiggestInt*(s: openArray[char], number: var BiggestInt): int
  ## Parses an integer starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there is no integer. `ValueError` is raised if the parsed integer is out of the valid range. `parseInt("-2024_05_02", res) == 11`.
  proc parseInt*(s: openArray[char], number: var int): int
  ## Parses a natural number into `b`. This cannot raise an overflow error. `high(int)` is returned for an overflow. The number of processed character is returned. This is usually what you really want to use instead of `parseInt`:idx:.
  proc parseSaturatedNatural*(s: openArray[char], b: var int): int
  ## Parses an unsigned integer starting at `start` and stores the value into `number`. `ValueError` is raised if the parsed integer is out of the valid range. `parseBiggestUInt("12", res, 0) == 2`.
  proc parseBiggestUInt*(s: openArray[char], number: var BiggestUInt): int
  ## Parses an unsigned integer starting at `start` and stores the value into `number`. `ValueError` is raised if the parsed integer is out of the valid range. `parseUInt("3450", res) == 4`.
  proc parseUInt*(s: openArray[char], number: var uint): int
  ## Parses a float starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if a parsing error occurred.
  proc parseBiggestFloat*(s: openArray[char], number: var BiggestFloat): int
  ## Parses a float starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there occurred a parsing error. `parseFloat("32", res, 0) == 2`.
  proc parseFloat*(s: openArray[char], number: var float): int

  ## Parse a size qualified by binary or metric units into `size`.  This format is often called "human readable".  Result is the number of processed chars or 0 on parse errors and size is rounded to the nearest integer.  Trailing garbage like "/s" in "1k/s" is allowed and detected by `result < s.len`.
  func parseSize*(s: openArray[char], size: var int64, alwaysBin=false): int
  ## Tokenizes the string `s` into substrings for interpolation purposes.
  iterator interpolatedFragments*(s: openArray[char]): tuple[kind: InterpolatedKind,

  ## Parses an identifier and stores it in ``ident``. Returns the number of the parsed characters or 0 in case of an error. If error, the value of `ident` is not changed.
  proc parseIdent*(s: string, ident: var string, start = 0): int

  ## Parses an identifier and returns it or an empty string in case of an error.
  proc parseIdent*(s: string, start = 0): string

  ## Parses a single character, stores it in `c` and returns 1. In case of error (if start >= s.len) it returns 0 and the value of `c` is unchanged.
  proc parseChar*(s: string, c: var char, start = 0): int

  ## Skips the whitespace starting at ``s[start]``. Returns the number of skipped characters.
  proc skipWhitespace*(s: string, start = 0): int

  ## Skips the `token` starting at ``s[start]``. Returns the length of `token` or 0 if there was no `token` at ``s[start]``.
  proc skip*(s, token: string, start = 0): int

  ## Same as `skip` but case is ignored for token matching.
  proc skipIgnoreCase*(s, token: string, start = 0): int

  ## Skips all characters until one char from the set `until` is found or the end is reached. Returns number of characters skipped.
  proc skipUntil*(s: string, until: set[char], start = 0): int

  ## Skips all characters until the char `until` is found or the end is reached. Returns number of characters skipped.
  proc skipUntil*(s: string, until: char, start = 0): int

  ## Skips all characters while one char from the set `toSkip` is found. Returns number of characters skipped.
  proc skipWhile*(s: string, toSkip: set[char], start = 0): int

  ## Finds the first occurrence of ``first``, then returns everything from there up to ``second`` (if ``second`` is '\0', then ``first`` is used).
  proc captureBetween*(s: string, first: char, second = '\0', start = 0): string

  ## Parses an integer starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there is no integer. `ValueError` is raised if the parsed integer is out of the valid range.
  proc parseBiggestInt*(s: string, number: var BiggestInt, start = 0): int

  ## Parses an integer starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there is no integer. `ValueError` is raised if the parsed integer is out of the valid range.
  proc parseInt*(s: string, number: var int, start = 0): int
  ## Parses a natural number into `b`. This cannot raise an overflow error. `high(int)` is returned for an overflow. The number of processed character is returned. This is usually what you really want to use instead of `parseInt`:idx:.
  proc parseSaturatedNatural*(s: string, b: var int, start = 0): int

  ## Parses an unsigned integer starting at `start` and stores the value into `number`. `ValueError` is raised if the parsed integer is out of the valid range.
  proc parseBiggestUInt*(s: string, number: var BiggestUInt, start = 0): int

  ## Parses an unsigned integer starting at `start` and stores the value into `number`. `ValueError` is raised if the parsed integer is out of the valid range.
  proc parseUInt*(s: string, number: var uint, start = 0): int

  ## Parses a float starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if a parsing error occurred.
  proc parseBiggestFloat*(s: string, number: var BiggestFloat, start = 0): int

  ## Parses a float starting at `start` and stores the value into `number`. Result is the number of processed chars or 0 if there occurred a parsing error.
  proc parseFloat*(s: string, number: var float, start = 0): int
  ## Tokenizes the string `s` into substrings for interpolation purposes.
  iterator interpolatedFragments*(s: string): tuple[kind: InterpolatedKind,
