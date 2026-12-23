-- | Import `GHC.Unicode` to use the exported functions from `base`.
module GHC.Unicode where

  -- | The Unicode general category of the character. This relies on the Enum instance of GeneralCategory, which must remain in the same order as the categories are presented in the Unicode standard.
  generalCategory :: Char -> GeneralCategory

  -- | Selects alphabetic Unicode characters (lower-case, upper-case and title-case letters, plus letters of caseless scripts and modifiers letters). This function is equivalent to isLetter.
  isAlpha :: Char -> Bool

  -- | Selects alphabetic or numeric Unicode characters.
  isAlphaNum :: Char -> Bool

  -- | Selects the first 128 characters of the Unicode character set, corresponding to the ASCII character set.
  isAscii :: Char -> Bool

  -- | Selects ASCII lower-case letters, i.e. characters satisfying both isAscii and isLower.
  isAsciiLower :: Char -> Bool

  -- | Selects ASCII upper-case letters, i.e. characters satisfying both isAscii and isUpper.
  isAsciiUpper :: Char -> Bool

  -- | Selects control characters, which are the non-printing characters of the Latin-1 subset of Unicode.
  isControl :: Char -> Bool

  -- | Selects ASCII digits, i.e. '0'..'9'.
  isDigit :: Char -> Bool

  -- | Selects ASCII hexadecimal digits, i.e. '0'..'9', 'a'..'f', 'A'..'F'.
  isHexDigit :: Char -> Bool

  -- | Selects the first 256 characters of the Unicode character set, corresponding to the ISO 8859-1 (Latin-1) character set.
  isLatin1 :: Char -> Bool

  -- | Selects lower-case alphabetic Unicode characters (letters).
  isLower :: Char -> Bool

  -- | Selects lower-case Unicode letter-like characters.
  isLowerCase :: Char -> Bool

  -- | Selects ASCII octal digits, i.e. '0'..'7'.
  isOctDigit :: Char -> Bool

  -- | Selects printable Unicode characters (letters, numbers, marks, punctuation, symbols and spaces).
  isPrint :: Char -> Bool

  -- | Selects Unicode punctuation characters, including various kinds of connectors, brackets and quotes.
  isPunctuation :: Char -> Bool

  -- | Returns True for any Unicode space character, and the control characters \t, \n, \r, \f, \v.
  isSpace :: Char -> Bool

  -- | Selects Unicode symbol characters, including mathematical and currency symbols.
  isSymbol :: Char -> Bool

  -- | Selects upper-case or title-case alphabetic Unicode characters (letters). Title case is used by a small number of letter ligatures like the single-character form of Lj.
  isUpper :: Char -> Bool

  -- | Selects upper-case Unicode letter-like characters.
  isUpperCase :: Char -> Bool

  -- | Convert a letter to the corresponding lower-case letter, if any. Any other character is returned unchanged.
  toLower :: Char -> Char

  -- | Convert a letter to the corresponding title-case or upper-case letter, if any. (Title case differs from upper case only for a small number of ligature letters.) Any other character is returned unchanged.
  toTitle :: Char -> Char

  -- | Convert a letter to the corresponding upper-case letter, if any. Any other character is returned unchanged.
  toUpper :: Char -> Char

  -- | Version of Unicode standard used by base: 17.0.0.
  unicodeVersion :: Version
