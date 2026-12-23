-- | Import `GHC.ResponseFile` to use the exported functions from `base`.
module GHC.ResponseFile where

  -- | Given a list of strings, concatenate them into a single string with escaping of certain characters, and the addition of a newline between each string. The escaping is done by adding a single backslash character before any whitespace, single quote, double quote, or backslash character, so this escaping character must be removed. Unescaped whitespace (in this case, newline) is part of this "transport" format to indicate the end of the previous string and the start of a new string.
  escapeArgs :: [String] -> String

  -- | Arguments which look like @foo will be replaced with the contents of file foo. A gcc-like syntax for response files arguments is expected. This must re-constitute the argument list by doing an inverse of the escaping mechanism done by the calling-program side.
  expandResponse :: [String] -> IO [String]

  -- | Like getArgs, but can also read arguments supplied via response files.
  getArgsWithResponseFiles :: IO [String]

  -- | Given a string of concatenated strings, separate each by removing a layer of quoting and/or escaping of certain characters.
  unescapeArgs :: String -> [String]
