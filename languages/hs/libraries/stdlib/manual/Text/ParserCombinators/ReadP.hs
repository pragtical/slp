-- | Import `Text.ParserCombinators.ReadP` to use the exported functions from `base`.
module Text.ParserCombinators.ReadP where

  -- | between open close p parses open, followed by p and finally close. Only the value of p is returned.
  between :: ReadP open -> ReadP close -> ReadP a -> ReadP a

  -- | chainl p op x parses zero or more occurrences of p, separated by op. Returns a value produced by a left associative application of all functions returned by op. If there are no occurrences of p, x is returned.
  chainl :: ReadP a -> ReadP (a -> a -> a) -> a -> ReadP a

  -- | Like chainl, but parses one or more occurrences of p.
  chainl1 :: ReadP a -> ReadP (a -> a -> a) -> ReadP a

  -- | chainr p op x parses zero or more occurrences of p, separated by op. Returns a value produced by a right associative application of all functions returned by op. If there are no occurrences of p, x is returned.
  chainr :: ReadP a -> ReadP (a -> a -> a) -> a -> ReadP a

  -- | Like chainr, but parses one or more occurrences of p.
  chainr1 :: ReadP a -> ReadP (a -> a -> a) -> ReadP a

  -- | Parses and returns the specified character.
  char :: Char -> ReadP Char

  -- | Combines all parsers in the specified list.
  choice :: [ReadP a] -> ReadP a

  -- | count n p parses n occurrences of p in sequence. A list of results is returned.
  count :: Int -> ReadP a -> ReadP [a]

  -- | endBy p sep parses zero or more occurrences of p, separated and ended by sep.
  endBy :: ReadP a -> ReadP sep -> ReadP [a]

  -- | endBy p sep parses one or more occurrences of p, separated and ended by sep.
  endBy1 :: ReadP a -> ReadP sep -> ReadP [a]

  -- | Succeeds iff we are at the end of input
  eof :: ReadP ()

  -- | Transforms a parser into one that does the same, but in addition returns the exact characters read. IMPORTANT NOTE: gather gives a runtime error if its first argument is built using any occurrences of readS_to_P.
  gather :: ReadP a -> ReadP (String, a)

  -- | Consumes and returns the next character. Fails if there is no input left.
  get :: ReadP Char

  -- | Look-ahead: returns the part of the input that is left, without consuming it.
  look :: ReadP String

  -- | Parses zero or more occurrences of the given parser.
  many :: ReadP a -> ReadP [a]

  -- | Parses one or more occurrences of the given parser.
  many1 :: ReadP a -> ReadP [a]

  -- | manyTill p end parses zero or more occurrences of p, until end succeeds. Returns a list of values returned by p.
  manyTill :: ReadP a -> ReadP end -> ReadP [a]

  -- | Parses the first zero or more characters satisfying the predicate. Always succeeds, exactly once having consumed all the characters Hence NOT the same as (many (satisfy p))
  munch :: (Char -> Bool) -> ReadP String

  -- | Parses the first one or more characters satisfying the predicate. Fails if none, else succeeds exactly once having consumed all the characters Hence NOT the same as (many1 (satisfy p))
  munch1 :: (Char -> Bool) -> ReadP String

  -- | option x p will either parse p or return x without consuming any input.
  option :: a -> ReadP a -> ReadP a

  -- | optional p optionally parses p and always returns ().
  optional :: ReadP a -> ReadP ()

  -- | Always fails.
  pfail :: ReadP a

  -- | Converts a parser into a Haskell ReadS-style function. This is the main way in which you can "run" a ReadP parser: the expanded type is readP_to_S :: ReadP a -> String -> [(a,String)]
  readP_to_S :: ReadP a -> ReadS a

  -- | Converts a Haskell ReadS-style function into a parser. Warning: This introduces local backtracking in the resulting parser, and therefore a possible inefficiency.
  readS_to_P :: ReadS a -> ReadP a

  -- | Consumes and returns the next character, if it satisfies the specified predicate.
  satisfy :: (Char -> Bool) -> ReadP Char

  -- | sepBy p sep parses zero or more occurrences of p, separated by sep. Returns a list of values returned by p.
  sepBy :: ReadP a -> ReadP sep -> ReadP [a]

  -- | sepBy1 p sep parses one or more occurrences of p, separated by sep. Returns a list of values returned by p.
  sepBy1 :: ReadP a -> ReadP sep -> ReadP [a]

  -- | Like many, but discards the result.
  skipMany :: ReadP a -> ReadP ()

  -- | Like many1, but discards the result.
  skipMany1 :: ReadP a -> ReadP ()

  -- | Skips all whitespace.
  skipSpaces :: ReadP ()

  -- | Parses and returns the specified string.
  string :: String -> ReadP String
