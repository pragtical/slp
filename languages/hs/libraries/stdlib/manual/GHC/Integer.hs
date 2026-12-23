-- | Import `GHC.Integer` to use the exported functions from `base`.
module GHC.Integer where

  -- | Used to implement abs for the Num typeclass. This gives the absolute value of whatever integer is passed into it.
  absInteger :: Integer -> Integer

  -- | Apply `GHC.Integer.andInteger` at type `Integer -> Integer -> Integer`.
  andInteger :: Integer -> Integer -> Integer

  -- | Apply `GHC.Integer.bitInteger` at type `Int# -> Integer`.
  bitInteger :: Int# -> Integer

  -- | Used to implement compare for the Integral typeclass. This takes two integers, and outputs whether the first is less than, equal to, or greater than the second.
  compareInteger :: Integer -> Integer -> Ordering

  -- | Apply `GHC.Integer.complementInteger` at type `Integer -> Integer`.
  complementInteger :: Integer -> Integer

  -- | Apply `GHC.Integer.decodeDoubleInteger` at type `Double# -> (# Integer, Int# #)`.
  decodeDoubleInteger :: Double# -> (# Integer, Int# #)

  -- | Used to implement div for the Integral typeclass. This performs integer division on its two parameters, truncated towards negative infinity.
  divInteger :: Integer -> Integer -> Integer

  -- | Used to implement divMod for the Integral typeclass. This gives a tuple equivalent to
  divModInteger :: Integer -> Integer -> (# Integer, Integer #)

  -- | Apply `GHC.Integer.encodeDoubleInteger` at type `Integer -> Int# -> Double#`.
  encodeDoubleInteger :: Integer -> Int# -> Double#

  -- | Apply `GHC.Integer.encodeFloatInteger` at type `Integer -> Int# -> Float#`.
  encodeFloatInteger :: Integer -> Int# -> Float#

  -- | Used to implement (==) for the Eq typeclass. Outputs True if two integers are equal to each other.
  eqInteger :: Integer -> Integer -> Bool

  -- | Used to implement (>=) for the Ord typeclass. Outputs True if the first argument is greater than or equal to the second.
  geInteger :: Integer -> Integer -> Bool

  -- | Used to implement (>) for the Ord typeclass. Outputs True if the first argument is greater than the second.
  gtInteger :: Integer -> Integer -> Bool

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Integer.html
  hashInteger :: Integer -> Int#

  -- | Apply `GHC.Integer.integerToInt` at type `Integer -> Int#`.
  integerToInt :: Integer -> Int#

  -- | Apply `GHC.Integer.integerToWord` at type `Integer -> Word#`.
  integerToWord :: Integer -> Word#

  -- | Used to implement (<=) for the Ord typeclass. Outputs True if the first argument is less than or equal to the second.
  leInteger :: Integer -> Integer -> Bool

  -- | Used to implement (<) for the Ord typeclass. Outputs True if the first argument is less than the second.
  ltInteger :: Integer -> Integer -> Bool

  -- | Used to implement (-) for the Num typeclass. This gives the difference of two integers.
  minusInteger :: Integer -> Integer -> Integer

  -- | Used to implement mod for the Integral typeclass. This performs the modulo operation, satisfying
  modInteger :: Integer -> Integer -> Integer

  -- | Used to implement negate for the Num typeclass. This changes the sign of whatever integer is passed into it.
  negateInteger :: Integer -> Integer

  -- | Used to implement (/=) for the Eq typeclass. Outputs True if two integers are not equal to each other.
  neqInteger :: Integer -> Integer -> Bool

  -- | Apply `GHC.Integer.orInteger` at type `Integer -> Integer -> Integer`.
  orInteger :: Integer -> Integer -> Integer

  -- | Used to implement (+) for the Num typeclass. This gives the sum of two integers.
  plusInteger :: Integer -> Integer -> Integer

  -- | Apply `GHC.Integer.popCountInteger` at type `Integer -> Int#`.
  popCountInteger :: Integer -> Int#

  -- | Used to implement quot for the Integral typeclass. This performs integer division on its two parameters, truncated towards zero.
  quotInteger :: Integer -> Integer -> Integer

  -- | Used to implement quotRem for the Integral typeclass. This gives a tuple equivalent to
  quotRemInteger :: Integer -> Integer -> (# Integer, Integer #)

  -- | Used to implement rem for the Integral typeclass. This gives the remainder after integer division of its two parameters, satisfying
  remInteger :: Integer -> Integer -> Integer

  -- | Apply `GHC.Integer.shiftLInteger` at type `Integer -> Int# -> Integer`.
  shiftLInteger :: Integer -> Int# -> Integer

  -- | Apply `GHC.Integer.shiftRInteger` at type `Integer -> Int# -> Integer`.
  shiftRInteger :: Integer -> Int# -> Integer

  -- | Used to implement signum for the Num typeclass. This gives 1 for a positive integer, and -1 for a negative integer.
  signumInteger :: Integer -> Integer

  -- | Apply `GHC.Integer.smallInteger` at type `Int# -> Integer`.
  smallInteger :: Int# -> Integer

  -- | Apply `GHC.Integer.testBitInteger` at type `Integer -> Int# -> Bool`.
  testBitInteger :: Integer -> Int# -> Bool

  -- | Used to implement (*) for the Num typeclass. This gives the product of two integers.
  timesInteger :: Integer -> Integer -> Integer

  -- | Apply `GHC.Integer.wordToInteger` at type `Word# -> Integer`.
  wordToInteger :: Word# -> Integer

  -- | Apply `GHC.Integer.xorInteger` at type `Integer -> Integer -> Integer`.
  xorInteger :: Integer -> Integer -> Integer
