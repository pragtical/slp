-- | Import `GHC.Read` to use the exported functions from `base`.
module GHC.Read where

  -- | Parse the specified lexeme and continue as specified. Esp useful for nullary constructors; e.g. choose [("A", return A), ("B", return B)] We match both Ident and Symbol because the constructor might be an operator eg (:~:)
  choose :: [(String, ReadPrec a)] -> ReadPrec a

  -- | Apply `GHC.Read.expectP` at type `Lexeme -> ReadPrec ()`.
  expectP :: Lexeme -> ReadPrec ()

  -- | The lex function reads a single lexeme from the input, discarding initial white space, and returning the characters that constitute the lexeme. If the input string contains only white space, lex returns a single successful `lexeme' consisting of the empty string. (Thus lex "" = [("","")].) If there is no legal lexeme at the beginning of the input string, lex fails (i.e. returns []).
  lex :: ReadS String

  -- | Reads a non-empty string of decimal digits.
  lexDigits :: ReadS String

  -- | Read a string representation of a character, using Haskell source-language escape conventions. For example:
  lexLitChar :: ReadS String

  -- | Parse a single lexeme
  lexP :: ReadPrec Lexeme

  -- | (list p) parses a list of things parsed by p, using the usual square-bracket syntax.
  list :: ReadPrec a -> ReadPrec [a]

  -- | (paren p) parses "(P0)" where p parses "P0" in precedence context zero
  paren :: ReadPrec a -> ReadPrec a

  -- | (parens p) parses "P", "(P0)", "((P0))", etc, where p parses "P" in the current precedence context and parses "P0" in precedence context zero
  parens :: ReadPrec a -> ReadPrec a

  -- | Read parser for a record field, of the form fieldName=value. The fieldName must be an alphanumeric identifier; for symbols (operator-style) field names, e.g. (#), use readSymField). The second argument is a parser for the field value.
  readField :: String -> ReadPrec a -> ReadPrec a

  -- | Read parser for a record field, of the form fieldName#=value. That is, an alphanumeric identifier fieldName followed by the symbol #. The second argument is a parser for the field value.
  readFieldHash :: String -> ReadPrec a -> ReadPrec a

  -- | The method readList is provided to allow the programmer to give a specialised way of parsing lists of values. For example, this is used by the predefined Read instance of the Char type, where values of type String are expected to use double quotes, rather than square brackets.
  readList :: ReadS [a]

  -- | A possible replacement definition for the readList method (GHC only). This is only needed for GHC, and even then only for Read instances where readListPrec isn't defined as readListPrecDefault.
  readListDefault :: Read a => ReadS [a]

  -- | Proposed replacement for readList using new-style parsers (GHC only). The default definition uses readList. Instances that define readPrec should also define readListPrec as readListPrecDefault.
  readListPrec :: ReadPrec [a]

  -- | A possible replacement definition for the readListPrec method, defined using readPrec (GHC only).
  readListPrecDefault :: Read a => ReadPrec [a]

  -- | Read a string representation of a character, using Haskell source-language escape conventions, and convert it to the character that it encodes. For example:
  readLitChar :: ReadS Char

  -- | Apply `GHC.Read.readNumber` at type `Num a => (Lexeme -> ReadPrec a) -> ReadPrec a`.
  readNumber :: Num a => (Lexeme -> ReadPrec a) -> ReadPrec a

  -- | readParen True p parses what p parses, but surrounded with parentheses.
  readParen :: Bool -> ReadS a -> ReadS a

  -- | Proposed replacement for readsPrec using new-style parsers (GHC only).
  readPrec :: ReadPrec a

  -- | attempts to parse a value from the front of the string, returning a list of (parsed value, remaining string) pairs. If there is no successful parse, the returned list is empty.
  readsPrec :: Int -> ReadS a

  -- | Read parser for a symbol record field, of the form (###)=value (where ### is the field name). The field name must be a symbol (operator-style), e.g. (#). For regular (alphanumeric) field names, use readField. The second argument is a parser for the field value.
  readSymField :: String -> ReadPrec a -> ReadPrec a
