-- | Import `Text.Printf` to use the exported functions from `base`.
module Text.Printf where

  -- | Calls perror to indicate that there is a type error or similar in the given argument.
  errorBadArgument :: a

  -- | Calls perror to indicate an unknown format letter for a given type.
  errorBadFormat :: Char -> a

  -- | Calls perror to indicate that there is a missing argument in the argument list.
  errorMissingArgument :: a

  -- | Calls perror to indicate that the format string ended early.
  errorShortFormat :: a

  -- | Since: base-4.7.0.0
  formatArg :: a -> FieldFormatter

  -- | Formatter for Char values.
  formatChar :: Char -> FieldFormatter

  -- | Formatter for Int values.
  formatInt :: (Integral a, Bounded a) => a -> FieldFormatter

  -- | Formatter for Integer values.
  formatInteger :: Integer -> FieldFormatter

  -- | Formatter for RealFloat values.
  formatRealFloat :: RealFloat a => a -> FieldFormatter

  -- | Formatter for String values.
  formatString :: IsChar a => [a] -> FieldFormatter

  -- | Since: base-4.7.0.0
  fromChar :: Char -> c

  -- | Similar to printf, except that output is via the specified Handle. The return type is restricted to (IO a).
  hPrintf :: HPrintfType r => Handle -> String -> r

  -- | Since: base-4.7.0.0
  parseFormat :: a -> ModifierParser

  -- | Raises an error with a printf-specific prefix on the message string.
  perror :: String -> a

  -- | Format a variable number of arguments with the C-style formatting string.
  printf :: PrintfType r => String -> r

  -- | Since: base-4.7.0.0
  toChar :: c -> Char

  -- | Substitute a 'v' format character with the given default format character in the FieldFormat. A convenience for user-implemented types, which should support "%v".
  vFmt :: Char -> FieldFormat -> FieldFormat

  -- | Total width of the field.
  fmtWidth :: FieldFormat -> Maybe Int

  -- | Secondary field width specifier.
  fmtPrecision :: FieldFormat -> Maybe Int

  -- | Kind of filling or padding to be done.
  fmtAdjust :: FieldFormat -> Maybe FormatAdjustment

  -- | Whether to insist on a plus sign for positive numbers.
  fmtSign :: FieldFormat -> Maybe FormatSign

  -- | Indicates an "alternate format". See printf(3) for the details, which vary by argument spec.
  fmtAlternate :: FieldFormat -> Bool

  -- | Characters that appeared immediately to the left of fmtChar in the format and were accepted by the type's parseFormat. Normally the empty string.
  fmtModifiers :: FieldFormat -> String

  -- | The format character printf was invoked with. formatArg should fail unless this character matches the type. It is normal to handle many different format characters for a single type.
  fmtChar :: FieldFormat -> Char

  -- | Any modifiers found.
  fpModifiers :: FormatParse -> String

  -- | Primary format character.
  fpChar :: FormatParse -> Char

  -- | Rest of the format string.
  fpRest :: FormatParse -> String
