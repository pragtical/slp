-- | Import `Data.Char` to use the exported functions from `base`.
module Data.Char where

  -- | The toEnum method restricted to the type Char.
  chr :: Int -> Char

  -- | Convert a single digit Char to the corresponding Int. This function fails unless its argument satisfies isHexDigit, but recognises both upper- and lower-case hexadecimal digits (that is, '0'..'9', 'a'..'f', 'A'..'F').
  digitToInt :: Char -> Int

  -- | The Unicode general category of the character. This relies on the Enum instance of GeneralCategory, which must remain in the same order as the categories are presented in the Unicode standard.
  generalCategory :: Char -> GeneralCategory

  -- | Convert an Int in the range 0..15 to the corresponding single digit Char. This function fails on other inputs, and generates lower-case hexadecimal digits.
  intToDigit :: Int -> Char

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

  -- | Selects alphabetic Unicode characters (lower-case, upper-case and title-case letters, plus letters of caseless scripts and modifiers letters). This function is equivalent to isAlpha.
  isLetter :: Char -> Bool

  -- | Selects lower-case alphabetic Unicode characters (letters).
  isLower :: Char -> Bool

  -- | Selects lower-case Unicode letter-like characters.
  isLowerCase :: Char -> Bool

  -- | Selects Unicode mark characters, for example accents and the like, which combine with preceding characters.
  isMark :: Char -> Bool

  -- | Selects Unicode numeric characters, including digits from various scripts, Roman numerals, et cetera.
  isNumber :: Char -> Bool

  -- | Selects ASCII octal digits, i.e. '0'..'7'.
  isOctDigit :: Char -> Bool

  -- | Selects printable Unicode characters (letters, numbers, marks, punctuation, symbols and spaces).
  isPrint :: Char -> Bool

  -- | Selects Unicode punctuation characters, including various kinds of connectors, brackets and quotes.
  isPunctuation :: Char -> Bool

  -- | Selects Unicode space and separator characters.
  isSeparator :: Char -> Bool

  -- | Returns True for any Unicode space character, and the control characters \t, \n, \r, \f, \v.
  isSpace :: Char -> Bool

  -- | Selects Unicode symbol characters, including mathematical and currency symbols.
  isSymbol :: Char -> Bool

  -- | Selects upper-case or title-case alphabetic Unicode characters (letters). Title case is used by a small number of letter ligatures like the single-character form of Lj.
  isUpper :: Char -> Bool

  -- | Selects upper-case Unicode letter-like characters.
  isUpperCase :: Char -> Bool

  -- | Read a string representation of a character, using Haskell source-language escape conventions. For example:
  lexLitChar :: ReadS String

  -- | The fromEnum method restricted to the type Char.
  ord :: Char -> Int

  -- | Read a string representation of a character, using Haskell source-language escape conventions, and convert it to the character that it encodes. For example:
  readLitChar :: ReadS Char

  -- | Convert a character to a string using only printable characters, using Haskell source-language escape conventions. For example:
  showLitChar :: Char -> ShowS

  -- | Convert a letter to the corresponding lower-case letter, if any. Any other character is returned unchanged.
  toLower :: Char -> Char

  -- | Convert a letter to the corresponding title-case or upper-case letter, if any. (Title case differs from upper case only for a small number of ligature letters.) Any other character is returned unchanged.
  toTitle :: Char -> Char

  -- | Convert a letter to the corresponding upper-case letter, if any. Any other character is returned unchanged.
  toUpper :: Char -> Char
