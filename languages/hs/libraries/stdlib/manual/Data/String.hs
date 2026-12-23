-- | Import `Data.String` to use the exported functions from `base`.
module Data.String where

  -- | Since: base-4.9.0.0
  fromString :: String -> a

  -- | Splits the argument into a list of lines stripped of their terminating \n characters. The \n terminator is optional in a final non-empty line of the argument string.
  lines :: String -> [String]

  -- | Appends a \n character to each input string, then concatenates the results. Equivalent to foldMap (s -> s ++ "\n").
  unlines :: [String] -> String

  -- | unwords joins words with separating spaces (U+0020 SPACE).
  unwords :: [String] -> String

  -- | words breaks a string up into a list of words, which were delimited by white space (as defined by isSpace). This function trims any white spaces at the beginning and at the end.
  words :: String -> [String]
