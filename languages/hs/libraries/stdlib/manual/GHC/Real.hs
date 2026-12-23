-- | Import `GHC.Real` to use the exported functions from `base`.
module GHC.Real where

  -- | ceiling x returns the least integer not less than x
  ceiling :: Integral b => a -> b

  -- | Extract the denominator of the ratio in reduced form: the numerator and denominator have no common factor and the denominator is positive.
  denominator :: Ratio a -> a

  -- | Integer division truncated toward negative infinity.
  div :: a -> a -> a

  -- | simultaneous div and mod.
  divMod :: a -> a -> (a, a)

  -- | Apply `GHC.Real.divZeroError` at type `a`.
  divZeroError :: a

  -- | Apply `GHC.Real.even` at type `Integral a => a -> Bool`.
  even :: Integral a => a -> Bool

  -- | floor x returns the greatest integer not greater than x
  floor :: Integral b => a -> b

  -- | General coercion from Integral types.
  fromIntegral :: (Integral a, Num b) => a -> b

  -- | Conversion from a Rational (that is Ratio Integer). A floating literal stands for an application of fromRational to a value of type Rational, so such literals have type (Fractional a) => a.
  fromRational :: Rational -> a

  -- | gcd x y is the non-negative factor of both x and y of which every common factor of x and y is also a factor; for example gcd 4 2 = 2, gcd (-4) 6 = 2, gcd 0 4 = 4. gcd 0 0 = 0. (That is, the common divisor that is "greatest" in the divisibility preordering.)
  gcd :: Integral a => a -> a -> a

  -- | Apply `GHC.Real.infinity` at type `Rational`.
  infinity :: Rational

  -- | Apply `GHC.Real.integralEnumFrom` at type `(Integral a, Bounded a) => a -> [a]`.
  integralEnumFrom :: (Integral a, Bounded a) => a -> [a]

  -- | Apply `GHC.Real.integralEnumFromThen` at type `(Integral a, Bounded a) => a -> a -> [a]`.
  integralEnumFromThen :: (Integral a, Bounded a) => a -> a -> [a]

  -- | Apply `GHC.Real.integralEnumFromThenTo` at type `Integral a => a -> a -> a -> [a]`.
  integralEnumFromThenTo :: Integral a => a -> a -> a -> [a]

  -- | Apply `GHC.Real.integralEnumFromTo` at type `Integral a => a -> a -> [a]`.
  integralEnumFromTo :: Integral a => a -> a -> [a]

  -- | lcm x y is the smallest positive integer that both x and y divide.
  lcm :: Integral a => a -> a -> a

  -- | Apply `GHC.Real.mkRationalBase10` at type `Rational -> Integer -> Rational`.
  mkRationalBase10 :: Rational -> Integer -> Rational

  -- | Apply `GHC.Real.mkRationalBase2` at type `Rational -> Integer -> Rational`.
  mkRationalBase2 :: Rational -> Integer -> Rational

  -- | Apply `GHC.Real.mkRationalWithExponentBase` at type `Rational -> Integer -> FractionalExponentBase -> Rational`.
  mkRationalWithExponentBase :: Rational -> Integer -> FractionalExponentBase -> Rational

  -- | Integer modulus, satisfying
  mod :: a -> a -> a

  -- | Apply `GHC.Real.notANumber` at type `Rational`.
  notANumber :: Rational

  -- | Extract the numerator of the ratio in reduced form: the numerator and denominator have no common factor and the denominator is positive.
  numerator :: Ratio a -> a

  -- | Apply `GHC.Real.numericEnumFrom` at type `Fractional a => a -> [a]`.
  numericEnumFrom :: Fractional a => a -> [a]

  -- | Apply `GHC.Real.numericEnumFromThen` at type `Fractional a => a -> a -> [a]`.
  numericEnumFromThen :: Fractional a => a -> a -> [a]

  -- | Apply `GHC.Real.numericEnumFromThenTo` at type `(Ord a, Fractional a) => a -> a -> a -> [a]`.
  numericEnumFromThenTo :: (Ord a, Fractional a) => a -> a -> a -> [a]

  -- | Apply `GHC.Real.numericEnumFromTo` at type `(Ord a, Fractional a) => a -> a -> [a]`.
  numericEnumFromTo :: (Ord a, Fractional a) => a -> a -> [a]

  -- | Apply `GHC.Real.odd` at type `Integral a => a -> Bool`.
  odd :: Integral a => a -> Bool

  -- | Apply `GHC.Real.overflowError` at type `a`.
  overflowError :: a

  -- | Apply `GHC.Real.powImpl` at type `(Num a, Integral b) => a -> b -> a`.
  powImpl :: (Num a, Integral b) => a -> b -> a

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Real.html
  powImplAcc :: (Num a, Integral b) => a -> b -> a -> a

  -- | The function properFraction takes a real fractional number x and returns a pair (n,f) such that x = n+f, and:
  properFraction :: Integral b => a -> (b, a)

  -- | Integer division truncated toward zero.
  quot :: a -> a -> a

  -- | Simultaneous quot and rem.
  quotRem :: a -> a -> (a, a)

  -- | Apply `GHC.Real.ratioPrec` at type `Int`.
  ratioPrec :: Int

  -- | Apply `GHC.Real.ratioPrec1` at type `Int`.
  ratioPrec1 :: Int

  -- | Apply `GHC.Real.ratioZeroDenominatorError` at type `a`.
  ratioZeroDenominatorError :: a

  -- | General coercion to Fractional types.
  realToFrac :: (Real a, Fractional b) => a -> b

  -- | Reciprocal fraction.
  recip :: a -> a

  -- | reduce is a subsidiary function used only in this module. It normalises a ratio by dividing both numerator and denominator by their greatest common divisor.
  reduce :: Integral a => a -> a -> Ratio a

  -- | Integer remainder, satisfying
  rem :: a -> a -> a

  -- | round x returns the nearest integer to x; the even integer if x is equidistant between two integers
  round :: Integral b => a -> b

  -- | Converts a possibly-negative Real value to a string.
  showSigned :: Real a => (a -> ShowS) -> Int -> a -> ShowS

  -- | Conversion to Integer.
  toInteger :: a -> Integer

  -- | Rational equivalent of its real argument with full precision.
  toRational :: a -> Rational

  -- | truncate x returns the integer nearest x between zero and x
  truncate :: Integral b => a -> b

  -- | Apply `GHC.Real.underflowError` at type `a`.
  underflowError :: a
