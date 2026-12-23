-- | Import `GHC.Num` to use the exported functions from `base`.
module GHC.Num where

  -- | Absolute value.
  abs :: a -> a

  -- | Conversion from an Integer. An integer literal represents the application of the function fromInteger to the appropriate value of type Integer, so such literals have type (Num a) => a.
  fromInteger :: Integer -> a

  -- | Unary negation.
  negate :: a -> a

  -- | Deprecated: Use integerQuotRem# instead
  quotRemInteger :: Integer -> Integer -> (# Integer, Integer #)

  -- | Sign of a number. The functions abs and signum should satisfy the law:
  signum :: a -> a

  -- | the same as flip (-).
  subtract :: Num a => a -> a -> a
