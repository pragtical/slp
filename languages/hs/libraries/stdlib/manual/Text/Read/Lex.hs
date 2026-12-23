-- | Import `Text.Read.Lex` to use the exported functions from `base`.
module Text.Read.Lex where

  -- | Since: base-4.7.0.0
  expect :: Lexeme -> ReadP ()

  -- | Haskell lexer: returns the lexed string, rather than the lexeme
  hsLex :: ReadP String

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Text-Read-Lex.html
  isSymbolChar :: Char -> Bool

  -- | Apply `Text.Read.Lex.lex` at type `ReadP Lexeme`.
  lex :: ReadP Lexeme

  -- | Apply `Text.Read.Lex.lexChar` at type `ReadP Char`.
  lexChar :: ReadP Char

  -- | Since: base-4.7.0.0
  numberToFixed :: Integer -> Number -> Maybe (Integer, Integer)

  -- | Since: base-4.5.1.0
  numberToInteger :: Number -> Maybe Integer

  -- | Since: base-4.5.1.0
  numberToRangedRational :: (Int, Int) -> Number -> Maybe Rational

  -- | Since: base-4.6.0.0
  numberToRational :: Number -> Rational

  -- | Apply `Text.Read.Lex.readBinP` at type `(Eq a, Num a) => ReadP a`.
  readBinP :: (Eq a, Num a) => ReadP a

  -- | Apply `Text.Read.Lex.readDecP` at type `(Eq a, Num a) => ReadP a`.
  readDecP :: (Eq a, Num a) => ReadP a

  -- | Apply `Text.Read.Lex.readHexP` at type `(Eq a, Num a) => ReadP a`.
  readHexP :: (Eq a, Num a) => ReadP a

  -- | Apply `Text.Read.Lex.readIntP` at type `Num a => a -> (Char -> Bool) -> (Char -> Int) -> ReadP a`.
  readIntP :: Num a => a -> (Char -> Bool) -> (Char -> Int) -> ReadP a

  -- | Apply `Text.Read.Lex.readOctP` at type `(Eq a, Num a) => ReadP a`.
  readOctP :: (Eq a, Num a) => ReadP a
