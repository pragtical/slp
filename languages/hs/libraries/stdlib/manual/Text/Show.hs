-- | Import `Text.Show` to use the exported functions from `base`.
module Text.Show where

  -- | A specialised variant of showsPrec, using precedence context zero, and returning an ordinary String.
  show :: a -> String

  -- | utility function converting a Char to a show function that simply prepends the character unchanged.
  showChar :: Char -> ShowS

  -- | The method showList is provided to allow the programmer to give a specialised way of showing lists of values. For example, this is used by the predefined Show instance of the Char type, where values of type String should be shown in double quotes, rather than between square brackets.
  showList :: [a] -> ShowS

  -- | Show a list (using square brackets and commas), given a function for showing elements.
  showListWith :: (a -> ShowS) -> [a] -> ShowS

  -- | utility function that surrounds the inner show function with parentheses when the Bool parameter is True.
  showParen :: Bool -> ShowS -> ShowS

  -- | equivalent to showsPrec with a precedence of 0.
  shows :: Show a => a -> ShowS

  -- | Convert a value to a readable String.
  showsPrec :: Int -> a -> ShowS

  -- | utility function converting a String to a show function that simply prepends the string unchanged.
  showString :: String -> ShowS
