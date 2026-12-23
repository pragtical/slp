-- | Import `Text.Read` to use the exported functions from `base`.
module Text.Read where

  -- | The lex function reads a single lexeme from the input, discarding initial white space, and returning the characters that constitute the lexeme. If the input string contains only white space, lex returns a single successful `lexeme' consisting of the empty string. (Thus lex "" = [("","")].) If there is no legal lexeme at the beginning of the input string, lex fails (i.e. returns []).
  lex :: ReadS String

  -- | Parse a single lexeme
  lexP :: ReadPrec Lexeme

  -- | (parens p) parses "P", "(P0)", "((P0))", etc, where p parses "P" in the current precedence context and parses "P0" in precedence context zero
  parens :: ReadPrec a -> ReadPrec a

  -- | The read function reads input from a string, which must be completely consumed by the input process. read fails with an error if the parse is unsuccessful, and it is therefore discouraged from being used in real applications. Use readMaybe or readEither for safe alternatives.
  read :: Read a => String -> a

  -- | Parse a string using the Read instance. Succeeds if there is exactly one valid result. A Left value indicates a parse error.
  readEither :: Read a => String -> Either String a

  -- | The method readList is provided to allow the programmer to give a specialised way of parsing lists of values. For example, this is used by the predefined Read instance of the Char type, where values of type String are expected to use double quotes, rather than square brackets.
  readList :: ReadS [a]

  -- | A possible replacement definition for the readList method (GHC only). This is only needed for GHC, and even then only for Read instances where readListPrec isn't defined as readListPrecDefault.
  readListDefault :: Read a => ReadS [a]

  -- | Proposed replacement for readList using new-style parsers (GHC only). The default definition uses readList. Instances that define readPrec should also define readListPrec as readListPrecDefault.
  readListPrec :: ReadPrec [a]

  -- | A possible replacement definition for the readListPrec method, defined using readPrec (GHC only).
  readListPrecDefault :: Read a => ReadPrec [a]

  -- | Parse a string using the Read instance. Succeeds if there is exactly one valid result.
  readMaybe :: Read a => String -> Maybe a

  -- | readParen True p parses what p parses, but surrounded with parentheses.
  readParen :: Bool -> ReadS a -> ReadS a

  -- | Proposed replacement for readsPrec using new-style parsers (GHC only).
  readPrec :: ReadPrec a

  -- | equivalent to readsPrec with a precedence of 0.
  reads :: Read a => ReadS a

  -- | attempts to parse a value from the front of the string, returning a list of (parsed value, remaining string) pairs. If there is no successful parse, the returned list is empty.
  readsPrec :: Int -> ReadS a
