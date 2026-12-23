-- | Import `Numeric.Natural` to use the exported functions from `base`.
module Numeric.Natural where

  -- | Natural subtraction. Returns Nothings for non-positive results.
  minusNaturalMaybe :: Natural -> Natural -> Maybe Natural
