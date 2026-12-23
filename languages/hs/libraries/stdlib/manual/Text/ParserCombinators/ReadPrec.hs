-- | Import `Text.ParserCombinators.ReadPrec` to use the exported functions from `base`.
module Text.ParserCombinators.ReadPrec where

  -- | Combines all parsers in the specified list.
  choice :: [ReadPrec a] -> ReadPrec a

  -- | Consumes and returns the next character. Fails if there is no input left.
  get :: ReadPrec Char

  -- | Lift a precedence-insensitive ReadP to a ReadPrec.
  lift :: ReadP a -> ReadPrec a

  -- | Look-ahead: returns the part of the input that is left, without consuming it.
  look :: ReadPrec String

  -- | Apply `Text.ParserCombinators.ReadPrec.minPrec` at type `Prec`.
  minPrec :: Prec

  -- | Always fails.
  pfail :: ReadPrec a

  -- | (prec n p) checks whether the precedence context is less than or equal to n, and
  prec :: Prec -> ReadPrec a -> ReadPrec a

  -- | Apply `Text.ParserCombinators.ReadPrec.readP_to_Prec` at type `(Int -> ReadP a) -> ReadPrec a`.
  readP_to_Prec :: (Int -> ReadP a) -> ReadPrec a

  -- | Apply `Text.ParserCombinators.ReadPrec.readPrec_to_P` at type `ReadPrec a -> Int -> ReadP a`.
  readPrec_to_P :: ReadPrec a -> Int -> ReadP a

  -- | Apply `Text.ParserCombinators.ReadPrec.readPrec_to_S` at type `ReadPrec a -> Int -> ReadS a`.
  readPrec_to_S :: ReadPrec a -> Int -> ReadS a

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Text-ParserCombinators-ReadPrec.html
  readS_to_Prec :: (Int -> ReadS a) -> ReadPrec a

  -- | Resets the precedence context to zero.
  reset :: ReadPrec a -> ReadPrec a

  -- | Increases the precedence context by one.
  step :: ReadPrec a -> ReadPrec a
