-- | Import `System.Console.GetOpt` to use the exported functions from `base`.
module System.Console.GetOpt where

  -- | Process the command-line, and return the list of values that matched (and those that didn't). The arguments are:
  getOpt :: ArgOrder a -> [OptDescr a] -> [String] -> ([a], [String], [String])

  -- | This is almost the same as getOpt, but returns a quadruple consisting of the option arguments, a list of non-options, a list of unrecognized options, and a list of error messages.
  getOpt' :: ArgOrder a -> [OptDescr a] -> [String] -> ([a], [String], [String], [String])

  -- | Return a string describing the usage of a command, derived from the header (first argument) and the options described by the second argument.
  usageInfo :: String -> [OptDescr a] -> String
