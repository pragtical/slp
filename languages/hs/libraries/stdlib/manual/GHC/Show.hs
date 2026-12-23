-- | Import `GHC.Show` to use the exported functions from `base`.
module GHC.Show where

  -- | Apply `GHC.Show.appPrec` at type `Int`.
  appPrec :: Int

  -- | Apply `GHC.Show.appPrec1` at type `Int`.
  appPrec1 :: Int

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Show.html
  asciiTab :: [String]

  -- | Convert an Int in the range 0..15 to the corresponding single digit Char. This function fails on other inputs, and generates lower-case hexadecimal digits.
  intToDigit :: Int -> Char

  -- | Apply `GHC.Show.protectEsc` at type `(Char -> Bool) -> ShowS -> ShowS`.
  protectEsc :: (Char -> Bool) -> ShowS -> ShowS

  -- | A specialised variant of showsPrec, using precedence context zero, and returning an ordinary String.
  show :: a -> String

  -- | utility function converting a Char to a show function that simply prepends the character unchanged.
  showChar :: Char -> ShowS

  -- | Apply `GHC.Show.showCommaSpace` at type `ShowS`.
  showCommaSpace :: ShowS

  -- | The method showList is provided to allow the programmer to give a specialised way of showing lists of values. For example, this is used by the predefined Show instance of the Char type, where values of type String should be shown in double quotes, rather than between square brackets.
  showList :: [a] -> ShowS

  -- | Apply `GHC.Show.showList__` at type `(a -> ShowS) -> [a] -> ShowS`.
  showList__ :: (a -> ShowS) -> [a] -> ShowS

  -- | Convert a character to a string using only printable characters, using Haskell source-language escape conventions. For example:
  showLitChar :: Char -> ShowS

  -- | Same as showLitChar, but for strings It converts the string to a string using Haskell escape conventions for non-printable characters. Does not add double-quotes around the whole thing; the caller should do that. The main difference from showLitChar (apart from the fact that the argument is a string not a list) is that we must escape double-quotes
  showLitString :: String -> ShowS

  -- | Like showLitString (expand escape characters using Haskell escape conventions), but * break the string into multiple lines * wrap the entire thing in double quotes Example: showMultiLineString "hellongoodbyenblah" returns [""hello\n\", "\goodbyen\", "\blah""]
  showMultiLineString :: String -> [String]

  -- | utility function that surrounds the inner show function with parentheses when the Bool parameter is True.
  showParen :: Bool -> ShowS -> ShowS

  -- | equivalent to showsPrec with a precedence of 0.
  shows :: Show a => a -> ShowS

  -- | Apply `GHC.Show.showSignedInt` at type `Int -> Int -> ShowS`.
  showSignedInt :: Int -> Int -> ShowS

  -- | Apply `GHC.Show.showSpace` at type `ShowS`.
  showSpace :: ShowS

  -- | Convert a value to a readable String.
  showsPrec :: Int -> a -> ShowS

  -- | utility function converting a String to a show function that simply prepends the string unchanged.
  showString :: String -> ShowS
