-- | Import `GHC.Float` to use the exported functions from `base`.
module GHC.Float where

  -- | Apply `GHC.Float.acos` at type `a -> a`.
  acos :: a -> a

  -- | Apply `GHC.Float.acosDouble` at type `Double -> Double`.
  acosDouble :: Double -> Double

  -- | Apply `GHC.Float.acosFloat` at type `Float -> Float`.
  acosFloat :: Float -> Float

  -- | Apply `GHC.Float.acosh` at type `a -> a`.
  acosh :: a -> a

  -- | Apply `GHC.Float.acoshDouble` at type `Double -> Double`.
  acoshDouble :: Double -> Double

  -- | Apply `GHC.Float.acoshFloat` at type `Float -> Float`.
  acoshFloat :: Float -> Float

  -- | Apply `GHC.Float.asin` at type `a -> a`.
  asin :: a -> a

  -- | Apply `GHC.Float.asinDouble` at type `Double -> Double`.
  asinDouble :: Double -> Double

  -- | Apply `GHC.Float.asinFloat` at type `Float -> Float`.
  asinFloat :: Float -> Float

  -- | Apply `GHC.Float.asinh` at type `a -> a`.
  asinh :: a -> a

  -- | Apply `GHC.Float.asinhDouble` at type `Double -> Double`.
  asinhDouble :: Double -> Double

  -- | Apply `GHC.Float.asinhFloat` at type `Float -> Float`.
  asinhFloat :: Float -> Float

  -- | Apply `GHC.Float.atan` at type `a -> a`.
  atan :: a -> a

  -- | a version of arctangent taking two real floating-point arguments. For real floating x and y, atan2 y x computes the angle (from the positive x-axis) of the vector from the origin to the point (x,y). atan2 y x returns a value in the range [-pi, pi]. It follows the Common Lisp semantics for the origin when signed zeroes are supported. atan2 y 1, with y in a type that is RealFloat, should return the same value as atan y. A default definition of atan2 is provided, but implementors can provide a more accurate implementation.
  atan2 :: a -> a -> a

  -- | Apply `GHC.Float.atanDouble` at type `Double -> Double`.
  atanDouble :: Double -> Double

  -- | Apply `GHC.Float.atanFloat` at type `Float -> Float`.
  atanFloat :: Float -> Float

  -- | Apply `GHC.Float.atanh` at type `a -> a`.
  atanh :: a -> a

  -- | Apply `GHC.Float.atanhDouble` at type `Double -> Double`.
  atanhDouble :: Double -> Double

  -- | Apply `GHC.Float.atanhFloat` at type `Float -> Float`.
  atanhFloat :: Float -> Float

  -- | castDoubleToWord64 f does a bit-for-bit copy from a floating-point value to an integral value.
  castDoubleToWord64 :: Double -> Word64

  -- | castFloatToWord32 f does a bit-for-bit copy from a floating-point value to an integral value.
  castFloatToWord32 :: Float -> Word32

  -- | castWord32ToFloat w does a bit-for-bit copy from an integral value to a floating-point value.
  castWord32ToFloat :: Word32 -> Float

  -- | castWord64ToDouble w does a bit-for-bit copy from an integral value to a floating-point value.
  castWord64ToDouble :: Word64 -> Double

  -- | Apply `GHC.Float.ceilingDouble` at type `Integral b => Double -> b`.
  ceilingDouble :: Integral b => Double -> b

  -- | Apply `GHC.Float.ceilingFloat` at type `Integral b => Float -> b`.
  ceilingFloat :: Integral b => Float -> b

  -- | Used to prevent exponent over/underflow when encoding floating point numbers. This is also the same as
  clamp :: Int -> Int -> Int

  -- | Apply `GHC.Float.cos` at type `a -> a`.
  cos :: a -> a

  -- | Apply `GHC.Float.cosDouble` at type `Double -> Double`.
  cosDouble :: Double -> Double

  -- | Apply `GHC.Float.cosFloat` at type `Float -> Float`.
  cosFloat :: Float -> Float

  -- | Apply `GHC.Float.cosh` at type `a -> a`.
  cosh :: a -> a

  -- | Apply `GHC.Float.coshDouble` at type `Double -> Double`.
  coshDouble :: Double -> Double

  -- | Apply `GHC.Float.coshFloat` at type `Float -> Float`.
  coshFloat :: Float -> Float

  -- | The function decodeFloat applied to a real floating-point number returns the significand expressed as an Integer and an appropriately scaled exponent (an Int). 
  decodeFloat :: a -> (Integer, Int)

  -- | Apply `GHC.Float.divideDouble` at type `Double -> Double -> Double`.
  divideDouble :: Double -> Double -> Double

  -- | Apply `GHC.Float.divideFloat` at type `Float -> Float -> Float`.
  divideFloat :: Float -> Float -> Float

  -- | Apply `GHC.Float.double2Float` at type `Double -> Float`.
  double2Float :: Double -> Float

  -- | Apply `GHC.Float.double2Int` at type `Double -> Int`.
  double2Int :: Double -> Int

  -- | encodeFloat performs the inverse of decodeFloat in the sense that for finite x with the exception of -0.0, uncurry encodeFloat (decodeFloat x) = x. encodeFloat m n is one of the two closest representable floating-point numbers to m*b^^n (or ±Infinity if overflow occurs); usually the closer, but if m contains too many bits, the result may be rounded in the wrong direction.
  encodeFloat :: Integer -> Int -> a

  -- | These may vanish in a future release
  eqDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Float.eqFloat` at type `Float -> Float -> Bool`.
  eqFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Float.exp` at type `a -> a`.
  exp :: a -> a

  -- | Apply `GHC.Float.expDouble` at type `Double -> Double`.
  expDouble :: Double -> Double

  -- | Apply `GHC.Float.expFloat` at type `Float -> Float`.
  expFloat :: Float -> Float

  -- | expm1 x computes exp x - 1, but provides more precise results for small (absolute) values of x if possible.
  expm1 :: a -> a

  -- | Apply `GHC.Float.expm1Double` at type `Double -> Double`.
  expm1Double :: Double -> Double

  -- | Apply `GHC.Float.expm1Float` at type `Float -> Float`.
  expm1Float :: Float -> Float

  -- | exponent corresponds to the second component of decodeFloat. exponent 0 = 0 and for finite nonzero x, exponent x = snd (decodeFloat x) + floatDigits x. If x is a finite floating-point number, it is equal in value to significand x * b ^^ exponent x, where b is the floating-point radix. The behaviour is unspecified on infinite or NaN values.
  exponent :: a -> Int

  -- | Apply `GHC.Float.expt` at type `Integer -> Int -> Integer`.
  expt :: Integer -> Int -> Integer

  -- | Apply `GHC.Float.expts` at type `Array Int Integer`.
  expts :: Array Int Integer

  -- | Apply `GHC.Float.expts10` at type `Array Int Integer`.
  expts10 :: Array Int Integer

  -- | Apply `GHC.Float.fabsDouble` at type `Double -> Double`.
  fabsDouble :: Double -> Double

  -- | Apply `GHC.Float.fabsFloat` at type `Float -> Float`.
  fabsFloat :: Float -> Float

  -- | Apply `GHC.Float.float2Double` at type `Float -> Double`.
  float2Double :: Float -> Double

  -- | Apply `GHC.Float.float2Int` at type `Float -> Int`.
  float2Int :: Float -> Int

  -- | a constant function, returning the number of digits of floatRadix in the significand
  floatDigits :: a -> Int

  -- | a constant function, returning the radix of the representation (often 2)
  floatRadix :: a -> Integer

  -- | A constant function, returning the lowest and highest values that exponent x may assume for a normal x. The relation to IEEE emin and emax is floatRange x = (emin + 1, emax + 1).
  floatRange :: a -> (Int, Int)

  -- | floatToDigits takes a base and a non-negative RealFloat number, and returns a list of digits and an exponent. In particular, if x>=0, and
  floatToDigits :: RealFloat a => Integer -> a -> ([Int], Int)

  -- | Apply `GHC.Float.floorDouble` at type `Integral b => Double -> b`.
  floorDouble :: Integral b => Double -> b

  -- | Apply `GHC.Float.floorFloat` at type `Integral b => Float -> b`.
  floorFloat :: Integral b => Float -> b

  -- | Apply `GHC.Float.formatRealFloat` at type `RealFloat a => FFFormat -> Maybe Int -> a -> String`.
  formatRealFloat :: RealFloat a => FFFormat -> Maybe Int -> a -> String

  -- | Apply `GHC.Float.formatRealFloatAlt` at type `RealFloat a => FFFormat -> Maybe Int -> Bool -> a -> String`.
  formatRealFloatAlt :: RealFloat a => FFFormat -> Maybe Int -> Bool -> a -> String

  -- | Converts a Rational value into any type in class RealFloat.
  fromRat :: RealFloat a => Rational -> a

  -- | Apply `GHC.Float.fromRat'` at type `RealFloat a => Rational -> a`.
  fromRat' :: RealFloat a => Rational -> a

  -- | Apply `GHC.Float.fromRat''` at type `RealFloat a => Int -> Int -> Integer -> Integer -> a`.
  fromRat'' :: RealFloat a => Int -> Int -> Integer -> Integer -> a

  -- | Apply `GHC.Float.geDouble` at type `Double -> Double -> Bool`.
  geDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Float.geFloat` at type `Float -> Float -> Bool`.
  geFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Float.gtDouble` at type `Double -> Double -> Bool`.
  gtDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Float.gtFloat` at type `Float -> Float -> Bool`.
  gtFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Float.int2Double` at type `Int -> Double`.
  int2Double :: Int -> Double

  -- | Apply `GHC.Float.int2Float` at type `Int -> Float`.
  int2Float :: Int -> Float

  -- | Converts a positive integer to a floating-point value.
  integerToBinaryFloat' :: RealFloat a => Integer -> a

  -- | True if the argument is too small to be represented in normalized format
  isDenormalized :: a -> Bool

  -- | Apply `GHC.Float.isDoubleDenormalized` at type `Double -> Int`.
  isDoubleDenormalized :: Double -> Int

  -- | Apply `GHC.Float.isDoubleFinite` at type `Double -> Int`.
  isDoubleFinite :: Double -> Int

  -- | Apply `GHC.Float.isDoubleInfinite` at type `Double -> Int`.
  isDoubleInfinite :: Double -> Int

  -- | Apply `GHC.Float.isDoubleNaN` at type `Double -> Int`.
  isDoubleNaN :: Double -> Int

  -- | Apply `GHC.Float.isDoubleNegativeZero` at type `Double -> Int`.
  isDoubleNegativeZero :: Double -> Int

  -- | Apply `GHC.Float.isFloatDenormalized` at type `Float -> Int`.
  isFloatDenormalized :: Float -> Int

  -- | Apply `GHC.Float.isFloatFinite` at type `Float -> Int`.
  isFloatFinite :: Float -> Int

  -- | Apply `GHC.Float.isFloatInfinite` at type `Float -> Int`.
  isFloatInfinite :: Float -> Int

  -- | Apply `GHC.Float.isFloatNaN` at type `Float -> Int`.
  isFloatNaN :: Float -> Int

  -- | Apply `GHC.Float.isFloatNegativeZero` at type `Float -> Int`.
  isFloatNegativeZero :: Float -> Int

  -- | True if the argument is an IEEE floating point number
  isIEEE :: a -> Bool

  -- | True if the argument is an IEEE infinity or negative infinity
  isInfinite :: a -> Bool

  -- | True if the argument is an IEEE "not-a-number" (NaN) value
  isNaN :: a -> Bool

  -- | True if the argument is an IEEE negative zero
  isNegativeZero :: a -> Bool

  -- | Apply `GHC.Float.leDouble` at type `Double -> Double -> Bool`.
  leDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Float.leFloat` at type `Float -> Float -> Bool`.
  leFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Float.log` at type `a -> a`.
  log :: a -> a

  -- | log1mexp x computes log (1 - exp x), but provides more precise results if possible.
  log1mexp :: a -> a

  -- | Default implementation for log1mexp requiring Ord to test against a threshold to decide which implementation variant to use.
  log1mexpOrd :: (Ord a, Floating a) => a -> a

  -- | log1p x computes log (1 + x), but provides more precise results for small (absolute) values of x if possible.
  log1p :: a -> a

  -- | Apply `GHC.Float.log1pDouble` at type `Double -> Double`.
  log1pDouble :: Double -> Double

  -- | log1pexp x computes log (1 + exp x), but provides more precise results if possible.
  log1pexp :: a -> a

  -- | Apply `GHC.Float.log1pFloat` at type `Float -> Float`.
  log1pFloat :: Float -> Float

  -- | Apply `GHC.Float.logBase` at type `a -> a -> a`.
  logBase :: a -> a -> a

  -- | Apply `GHC.Float.logDouble` at type `Double -> Double`.
  logDouble :: Double -> Double

  -- | Apply `GHC.Float.logFloat` at type `Float -> Float`.
  logFloat :: Float -> Float

  -- | Apply `GHC.Float.ltDouble` at type `Double -> Double -> Bool`.
  ltDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Float.ltFloat` at type `Float -> Float -> Bool`.
  ltFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Float.maxExpt` at type `Int`.
  maxExpt :: Int

  -- | Apply `GHC.Float.maxExpt10` at type `Int`.
  maxExpt10 :: Int

  -- | Apply `GHC.Float.minExpt` at type `Int`.
  minExpt :: Int

  -- | Apply `GHC.Float.minusDouble` at type `Double -> Double -> Double`.
  minusDouble :: Double -> Double -> Double

  -- | Apply `GHC.Float.minusFloat` at type `Float -> Float -> Float`.
  minusFloat :: Float -> Float -> Float

  -- | Apply `GHC.Float.negateDouble` at type `Double -> Double`.
  negateDouble :: Double -> Double

  -- | Apply `GHC.Float.negateFloat` at type `Float -> Float`.
  negateFloat :: Float -> Float

  -- | Apply `GHC.Float.pi` at type `a`.
  pi :: a

  -- | Apply `GHC.Float.plusDouble` at type `Double -> Double -> Double`.
  plusDouble :: Double -> Double -> Double

  -- | Apply `GHC.Float.plusFloat` at type `Float -> Float -> Float`.
  plusFloat :: Float -> Float -> Float

  -- | Apply `GHC.Float.powerDouble` at type `Double -> Double -> Double`.
  powerDouble :: Double -> Double -> Double

  -- | Apply `GHC.Float.powerFloat` at type `Float -> Float -> Float`.
  powerFloat :: Float -> Float -> Float

  -- | Apply `GHC.Float.properFractionDouble` at type `Integral b => Double -> (b, Double)`.
  properFractionDouble :: Integral b => Double -> (b, Double)

  -- | Apply `GHC.Float.properFractionFloat` at type `Integral b => Float -> (b, Float)`.
  properFractionFloat :: Integral b => Float -> (b, Float)

  -- | Apply `GHC.Float.rationalToDouble` at type `Integer -> Integer -> Double`.
  rationalToDouble :: Integer -> Integer -> Double

  -- | Apply `GHC.Float.rationalToFloat` at type `Integer -> Integer -> Float`.
  rationalToFloat :: Integer -> Integer -> Float

  -- | Apply `GHC.Float.roundDouble` at type `Integral b => Double -> b`.
  roundDouble :: Integral b => Double -> b

  -- | Apply `GHC.Float.roundFloat` at type `Integral b => Float -> b`.
  roundFloat :: Integral b => Float -> b

  -- | Apply `GHC.Float.roundTo` at type `Int -> Int -> [Int] -> (Int, [Int])`.
  roundTo :: Int -> Int -> [Int] -> (Int, [Int])

  -- | multiplies a floating-point number by an integer power of the radix
  scaleFloat :: Int -> a -> a

  -- | Show a signed RealFloat value to full precision using standard decimal notation for arguments whose absolute value lies between 0.1 and 9,999,999, and scientific notation otherwise.
  showFloat :: RealFloat a => a -> ShowS

  -- | Apply `GHC.Float.showSignedFloat` at type `RealFloat a => (a -> ShowS) -> Int -> a -> ShowS`.
  showSignedFloat :: RealFloat a => (a -> ShowS) -> Int -> a -> ShowS

  -- | The first component of decodeFloat, scaled to lie in the open interval (-1,1), either 0.0 or of absolute value >= 1/b, where b is the floating-point radix. The behaviour is unspecified on infinite or NaN values.
  significand :: a -> a

  -- | Apply `GHC.Float.sin` at type `a -> a`.
  sin :: a -> a

  -- | Apply `GHC.Float.sinDouble` at type `Double -> Double`.
  sinDouble :: Double -> Double

  -- | Apply `GHC.Float.sinFloat` at type `Float -> Float`.
  sinFloat :: Float -> Float

  -- | Apply `GHC.Float.sinh` at type `a -> a`.
  sinh :: a -> a

  -- | Apply `GHC.Float.sinhDouble` at type `Double -> Double`.
  sinhDouble :: Double -> Double

  -- | Apply `GHC.Float.sinhFloat` at type `Float -> Float`.
  sinhFloat :: Float -> Float

  -- | Apply `GHC.Float.sqrt` at type `a -> a`.
  sqrt :: a -> a

  -- | Apply `GHC.Float.sqrtDouble` at type `Double -> Double`.
  sqrtDouble :: Double -> Double

  -- | Apply `GHC.Float.sqrtFloat` at type `Float -> Float`.
  sqrtFloat :: Float -> Float

  -- | Deprecated: Use castDoubleToWord64# instead
  stgDoubleToWord64 :: Double# -> Word64#

  -- | Deprecated: Use castFloatToWord32# instead
  stgFloatToWord32 :: Float# -> Word32#

  -- | Deprecated: Use castWord32ToFloat# instead
  stgWord32ToFloat :: Word32# -> Float#

  -- | Deprecated: Use castWord64ToDouble# instead
  stgWord64ToDouble :: Word64# -> Double#

  -- | Apply `GHC.Float.tan` at type `a -> a`.
  tan :: a -> a

  -- | Apply `GHC.Float.tanDouble` at type `Double -> Double`.
  tanDouble :: Double -> Double

  -- | Apply `GHC.Float.tanFloat` at type `Float -> Float`.
  tanFloat :: Float -> Float

  -- | Apply `GHC.Float.tanh` at type `a -> a`.
  tanh :: a -> a

  -- | Apply `GHC.Float.tanhDouble` at type `Double -> Double`.
  tanhDouble :: Double -> Double

  -- | Apply `GHC.Float.tanhFloat` at type `Float -> Float`.
  tanhFloat :: Float -> Float

  -- | Apply `GHC.Float.timesDouble` at type `Double -> Double -> Double`.
  timesDouble :: Double -> Double -> Double

  -- | Apply `GHC.Float.timesFloat` at type `Float -> Float -> Float`.
  timesFloat :: Float -> Float -> Float

  -- | Apply `GHC.Float.truncateDouble` at type `Integral b => Double -> b`.
  truncateDouble :: Integral b => Double -> b

  -- | Apply `GHC.Float.truncateFloat` at type `Integral b => Float -> b`.
  truncateFloat :: Integral b => Float -> b

  -- | Apply `GHC.Float.word2Double` at type `Word -> Double`.
  word2Double :: Word -> Double

  -- | Apply `GHC.Float.word2Float` at type `Word -> Float`.
  word2Float :: Word -> Float
