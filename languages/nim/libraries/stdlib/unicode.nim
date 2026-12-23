import std/unicode

## This module provides support to handle the Unicode UTF-8 encoding.
module unicode

  ## Returns the number of runes of the string ``s``.
  proc runeLen*(s: openArray[char]): int

  ## Returns the number of bytes the rune starting at ``s[i]`` takes.
  proc runeLenAt*(s: openArray[char], i: Natural): int

  ## Returns the rune ``s[i]`` in ``result``.
  template fastRuneAt*(s: openArray[char] or string, i: int, result: untyped, doInc = true)

  ## Returns the rune in ``s`` at **byte index** ``i``.
  proc runeAt*(s: openArray[char], i: Natural): Rune

  ## Returns the position of the invalid byte in ``s`` if the string ``s`` does not hold valid UTF-8 data. Otherwise ``-1`` is returned.
  proc validateUtf8*(s: openArray[char]): int

  ## Copies UTF-8 representation of ``c`` into the preallocated string ``s`` starting at position ``pos``.
  template fastToUTF8Copy*(c: Rune, s: var string, pos: int, doInc = true)

  ## Converts a rune into its UTF-8 representation.
  proc toUTF8*(c: Rune): string

  ## Adds a rune ``c`` to a string ``s``.
  proc add*(s: var string; c: Rune)

  ## Returns the byte position of rune at position ``pos`` in ``s`` with an optional start byte position. Returns the special value -1 if it runs out of the string.
  proc runeOffset*(s: openArray[char], pos: Natural, start: Natural = 0): int

  ## Returns a tuple with the byte offset of the rune at position ``rev`` in ``s``, counting from the end (starting with 1) and the total number of runes in the string.
  proc runeReverseOffset*(s: openArray[char], rev: Positive): (int, int)

  ## Returns the rune at position ``pos``.
  proc runeAtPos*(s: openArray[char], pos: int): Rune

  ## Returns the rune at position ``pos`` as UTF8 String.
  proc runeStrAtPos*(s: openArray[char], pos: Natural): string

  ## Returns the UTF-8 substring starting at code point ``pos`` with ``len`` code points.
  proc runeSubStr*(s: openArray[char], pos: int, len: int = int.high): string

  ## Converts ``c`` into lower case. This works for any rune.
  proc toLower*(c: Rune): Rune

  ## Converts ``c`` into upper case. This works for any rune.
  proc toUpper*(c: Rune): Rune

  ## Converts ``c`` to title case.
  proc toTitle*(c: Rune): Rune

  ## Returns true if ``c`` is a lower case rune.
  proc isLower*(c: Rune): bool

  ## Returns true if ``c`` is a upper case rune.
  proc isUpper*(c: Rune): bool

  ## Returns true if ``c`` is an *alpha* rune (i.e., a letter).
  proc isAlpha*(c: Rune): bool

  ## Returns true if ``c`` is a Unicode titlecase code point.
  proc isTitle*(c: Rune): bool

  ## Returns true if ``c`` is a Unicode whitespace code point.
  proc isWhiteSpace*(c: Rune): bool

  ## Returns true if ``c`` is a Unicode combining code unit.
  proc isCombining*(c: Rune): bool
  ## Returns true if ``c`` is an *alpha* rune (i.e., a letter).
  proc isAlpha*(s: openArray[char]): bool
  ## Returns true if ``s`` contains all whitespace runes.
  proc isSpace*(s: openArray[char]): bool
  ## Converts ``c`` into upper case. This works for any rune. `toUpper("abγ") == "ABΓ"`.
  proc toUpper*(s: openArray[char]): string
  ## Converts ``c`` into lower case. This works for any rune. `toLower("ABΓ") == "abγ"`.
  proc toLower*(s: openArray[char]): string
  ## Swaps the case of runes in ``s``. `swapCase("Αlpha Βeta Γamma") == "αLPHA βETA γAMMA"`.
  proc swapCase*(s: openArray[char]): string
  ## Converts the first character of ``s`` into an upper-case rune. `capitalize("βeta") == "Βeta"`.
  proc capitalize*(s: openArray[char]): string
  ## Translates words in a string using the ``replacements`` proc to substitute words inside ``s`` with their replacements. `a.translate(wordToNumber) == "1 2 three four"`.
  proc translate*(s: openArray[char], replacements: proc(key: string): string): string
  ## Converts ``s`` to a unicode title. `title("αlpha βeta γamma") == "Αlpha Βeta Γamma"`.
  proc title*(s: openArray[char]): string

  ## Iterates over any rune of the string ``s`` returning runes.
  iterator runes*(s: openArray[char]): Rune

  ## Iterates over any rune of the string ``s`` returning utf8 values.
  iterator utf8*(s: openArray[char]): string

  ## Obtains a sequence containing the Runes in ``s``.
  proc toRunes*(s: openArray[char]): seq[Rune]

  ## Compares two UTF-8 strings and ignores the case. Returns:
  proc cmpRunesIgnoreCase*(a, b: openArray[char]): int

  ## Returns the reverse of ``s``, interpreting it as runes.
  proc reversed*(s: openArray[char]): string

  ## The number of bytes belonging to byte index ``s[i]``, including following combining code units.
  proc graphemeLen*(s: openArray[char]; i: Natural): Natural

  ## Length of the last rune in ``s[0..last]``. Returns the rune and its length in bytes.
  proc lastRune*(s: openArray[char]; last: int): (Rune, int)

  ## Returns the number of bytes the rune ``r`` takes.
  proc size*(r: Rune): int

  ## Splits a unicode string at whitespace runes. A run of whitespace counts as one separator and whitespace at the start and at the end is skipped, so no empty strings are yielded.
  iterator splitWhitespace*(s: openArray[char]): string
  ## Splits a unicode string at whitespace runes. A run of whitespace counts as one separator and whitespace at the start and at the end is skipped, so no empty strings are yielded.
  proc splitWhitespace*(s: openArray[char]): seq[string]

  ## Splits the unicode string ``s`` into substrings using a single separator. Substrings are separated by the rune ``sep``.
  iterator split*(s: openArray[char], sep: Rune, maxsplit: int = -1): string
  ## Splits the unicode string ``s`` into substrings using a single separator. Substrings are separated by the rune ``sep``. `toSeq(split(date, " -:T".toRunes)) ==`.
  proc split*(s: openArray[char], seps: openArray[Rune] = unicodeSpaces, maxsplit: int = -1)
  ## Splits the unicode string ``s`` into substrings using a single separator. Substrings are separated by the rune ``sep``. `toSeq(split(date, " -:T".toRunes)) ==`.
  proc split*(s: openArray[char], sep: Rune, maxsplit: int = -1): seq[string]
  ## Returns a string of `count` Runes `c`. `a.repeat(5) == "ñññññ"`.
  proc repeat*(c: Rune, count: Natural): string
  ## Aligns a unicode string ``s`` with ``padding``, so that it has a rune-length of ``count``. `align("abc", 4) == " abc"`.
  proc align*(s: openArray[char], count: Natural, padding = ' '.Rune): string
  ## Left-aligns a unicode string ``s`` with ``padding``, so that it has a rune-length of ``count``. `alignLeft("abc", 4) == "abc "`.
  proc alignLeft*(s: openArray[char], count: Natural, padding = ' '.Rune): string

  ## Returns the number of runes of the string ``s``.
  proc runeLen*(s: string): int

  ## Returns the number of bytes the rune starting at ``s[i]`` takes.
  proc runeLenAt*(s: string, i: Natural): int

  ## Returns the rune in ``s`` at **byte index** ``i``.
  proc runeAt*(s: string, i: Natural): Rune

  ## Returns the position of the invalid byte in ``s`` if the string ``s`` does not hold valid UTF-8 data. Otherwise ``-1`` is returned.
  proc validateUtf8*(s: string): int

  ## Returns the byte position of rune at position ``pos`` in ``s`` with an optional start byte position. Returns the special value -1 if it runs out of the string.
  proc runeOffset*(s: string, pos: Natural, start: Natural = 0): int

  ## Returns a tuple with the byte offset of the rune at position ``rev`` in ``s``, counting from the end (starting with 1) and the total number of runes in the string.
  proc runeReverseOffset*(s: string, rev: Positive): (int, int)

  ## Returns the rune at position ``pos``.
  proc runeAtPos*(s: string, pos: int): Rune

  ## Returns the rune at position ``pos`` as UTF8 String.
  proc runeStrAtPos*(s: string, pos: Natural): string

  ## Returns the UTF-8 substring starting at code point ``pos`` with ``len`` code points.
  proc runeSubStr*(s: string, pos: int, len: int = int.high): string

  ## Returns true if ``s`` contains all alphabetic runes.
  proc isAlpha*(s: string): bool

  ## Returns true if ``s`` contains all whitespace runes.
  proc isSpace*(s: string): bool

  ## Converts ``s`` into upper-case runes.
  proc toUpper*(s: string): string

  ## Converts ``s`` into lower-case runes.
  proc toLower*(s: string): string

  ## Swaps the case of runes in ``s``.
  proc swapCase*(s: string): string

  ## Converts the first character of ``s`` into an upper-case rune.
  proc capitalize*(s: string): string

  ## Translates words in a string using the ``replacements`` proc to substitute words inside ``s`` with their replacements.
  proc translate*(s: string, replacements: proc(key: string): string): string

  ## Converts ``s`` to a unicode title.
  proc title*(s: string): string

  ## Iterates over any rune of the string ``s`` returning runes.
  iterator runes*(s: string): Rune

  ## Iterates over any rune of the string ``s`` returning utf8 values.
  iterator utf8*(s: string): string

  ## Obtains a sequence containing the Runes in ``s``.
  proc toRunes*(s: string): seq[Rune]

  ## Compares two UTF-8 strings and ignores the case. Returns:
  proc cmpRunesIgnoreCase*(a, b: string): int

  ## Returns the reverse of ``s``, interpreting it as runes.
  proc reversed*(s: string): string

  ## The number of bytes belonging to byte index ``s[i]``, including following combining code unit.
  proc graphemeLen*(s: string; i: Natural): Natural

  ## Length of the last rune in ``s[0..last]``. Returns the rune and its length in bytes.
  proc lastRune*(s: string; last: int): (Rune, int)

  ## Splits a unicode string at whitespace runes.
  iterator splitWhitespace*(s: string): string

  ## The same as the `splitWhitespace <#splitWhitespace.i,string>`_ iterator, but is a proc that returns a sequence of substrings.
  proc splitWhitespace*(s: string): seq[string]

  ## Splits the unicode string ``s`` into substrings using a single separator. Substrings are separated by the rune ``sep``.
  iterator split*(s: string, sep: Rune, maxsplit: int = -1): string
  ## Splits the unicode string ``s`` into substrings using a single separator. Substrings are separated by the rune ``sep``. `toSeq(split(date, " -:T".toRunes)) ==`.
  proc split*(s: string, seps: openArray[Rune] = unicodeSpaces, maxsplit: int = -1)

  ## The same as the `split iterator <#split.i,string,Rune,int>`_, but is a proc that returns a sequence of substrings.
  proc split*(s: string, sep: Rune, maxsplit: int = -1): seq[string]

  ## Aligns a unicode string ``s`` with ``padding``, so that it has a rune-length of ``count``.
  proc align*(s: string, count: Natural, padding = ' '.Rune): string

  ## Left-aligns a unicode string ``s`` with ``padding``, so that it has a rune-length of ``count``.
  proc alignLeft*(s: string, count: Natural, padding = ' '.Rune): string
