-- | Import `Data.Tuple` to use the exported functions from `base`.
module Data.Tuple where

  -- | Convert an uncurried function to a curried function.
  curry :: ((a, b) -> c) -> a -> b -> c

  -- | Extract the first component of a pair.
  fst :: (a, b) -> a

  -- | Extract the value from a Solo. Very often, values should be extracted directly using pattern matching, to control just what gets evaluated when. getSolo is for convenience in situations where that is not the case:
  getSolo :: Solo a -> a

  -- | Extract the second component of a pair.
  snd :: (a, b) -> b

  -- | Swap the components of a pair.
  swap :: (a, b) -> (b, a)

  -- | uncurry converts a curried function to a function on pairs.
  uncurry :: (a -> b -> c) -> (a, b) -> c
