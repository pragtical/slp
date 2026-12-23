-- | Import `Data.Bifunctor` to use the exported functions from `base`.
module Data.Bifunctor where

  -- | Map over both arguments at the same time.
  bimap :: (a -> b) -> (c -> d) -> p a c -> p b d

  -- | Map covariantly over the first argument.
  first :: (a -> b) -> p a c -> p b c

  -- | Map covariantly over the second argument.
  second :: (b -> c) -> p a b -> p a c
