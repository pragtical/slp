-- | Import `Data.Ratio` to use the exported functions from `base`.
module Data.Ratio where

  -- | approxRational, applied to two real fractional numbers x and epsilon, returns the simplest rational number within epsilon of x. A rational number y is said to be simpler than another y' if
  approxRational :: RealFrac a => a -> a -> Rational

  -- | Extract the denominator of the ratio in reduced form: the numerator and denominator have no common factor and the denominator is positive.
  denominator :: Ratio a -> a

  -- | Extract the numerator of the ratio in reduced form: the numerator and denominator have no common factor and the denominator is positive.
  numerator :: Ratio a -> a
