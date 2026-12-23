-- | Import `Data.Fixed` to use the exported functions from `base`.
module Data.Fixed where

  -- | Generalisation of div to any instance of Real
  div' :: (Real a, Integral b) => a -> a -> b

  -- | Generalisation of divMod to any instance of Real
  divMod' :: (Real a, Integral b) => a -> a -> (b, a)

  -- | Generalisation of mod to any instance of Real
  mod' :: Real a => a -> a -> a

  -- | Provide the resolution for a fixed-point fractional number.
  resolution :: p a -> Integer

  -- | First arg is whether to chop off trailing zeros
  showFixed :: forall {k} (a :: k). HasResolution a => Bool -> Fixed a -> String
