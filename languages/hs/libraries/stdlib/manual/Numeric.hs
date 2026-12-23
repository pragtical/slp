-- | Import `Numeric` to use the exported functions from `base`.
module Numeric where

  -- | Apply `Numeric.acos` at type `a -> a`.
  acos :: a -> a

  -- | Apply `Numeric.acosh` at type `a -> a`.
  acosh :: a -> a

  -- | Apply `Numeric.asin` at type `a -> a`.
  asin :: a -> a

  -- | Apply `Numeric.asinh` at type `a -> a`.
  asinh :: a -> a

  -- | Apply `Numeric.atan` at type `a -> a`.
  atan :: a -> a

  -- | Apply `Numeric.atanh` at type `a -> a`.
  atanh :: a -> a

  -- | Apply `Numeric.cos` at type `a -> a`.
  cos :: a -> a

  -- | Apply `Numeric.cosh` at type `a -> a`.
  cosh :: a -> a

  -- | Apply `Numeric.exp` at type `a -> a`.
  exp :: a -> a

  -- | expm1 x computes exp x - 1, but provides more precise results for small (absolute) values of x if possible.
  expm1 :: a -> a

  -- | floatToDigits takes a base and a non-negative RealFloat number, and returns a list of digits and an exponent. In particular, if x>=0, and
  floatToDigits :: RealFloat a => Integer -> a -> ([Int], Int)

  -- | Converts a Rational value into any type in class RealFloat.
  fromRat :: RealFloat a => Rational -> a

  -- | Reads a non-empty string of decimal digits.
  lexDigits :: ReadS String

  -- | Apply `Numeric.log` at type `a -> a`.
  log :: a -> a

  -- | log1mexp x computes log (1 - exp x), but provides more precise results if possible.
  log1mexp :: a -> a

  -- | log1p x computes log (1 + x), but provides more precise results for small (absolute) values of x if possible.
  log1p :: a -> a

  -- | log1pexp x computes log (1 + exp x), but provides more precise results if possible.
  log1pexp :: a -> a

  -- | Apply `Numeric.logBase` at type `a -> a -> a`.
  logBase :: a -> a -> a

  -- | Apply `Numeric.pi` at type `a`.
  pi :: a

  -- | Read an unsigned number in binary notation.
  readBin :: (Eq a, Num a) => ReadS a

  -- | Read an unsigned number in decimal notation.
  readDec :: (Eq a, Num a) => ReadS a

  -- | Reads an unsigned RealFrac value, expressed in decimal scientific notation.
  readFloat :: RealFrac a => ReadS a

  -- | Read an unsigned number in hexadecimal notation. Both upper or lower case letters are allowed.
  readHex :: (Eq a, Num a) => ReadS a

  -- | Reads an unsigned integral value in an arbitrary base.
  readInt :: Num a => a -> (Char -> Bool) -> (Char -> Int) -> ReadS a

  -- | Read an unsigned number in octal notation.
  readOct :: (Eq a, Num a) => ReadS a

  -- | Reads a signed Real value, given a reader for an unsigned value.
  readSigned :: Real a => ReadS a -> ReadS a

  -- | Show non-negative Integral numbers in base 2.
  showBin :: Integral a => a -> ShowS

  -- | Show a signed RealFloat value using scientific (exponential) notation (e.g. 2.45e2, 1.5e-3).
  showEFloat :: RealFloat a => Maybe Int -> a -> ShowS

  -- | Show a signed RealFloat value using standard decimal notation (e.g. 245000, 0.0015).
  showFFloat :: RealFloat a => Maybe Int -> a -> ShowS

  -- | Show a signed RealFloat value using standard decimal notation (e.g. 245000, 0.0015).
  showFFloatAlt :: RealFloat a => Maybe Int -> a -> ShowS

  -- | Show a signed RealFloat value to full precision using standard decimal notation for arguments whose absolute value lies between 0.1 and 9,999,999, and scientific notation otherwise.
  showFloat :: RealFloat a => a -> ShowS

  -- | Show a signed RealFloat value using standard decimal notation for arguments whose absolute value lies between 0.1 and 9,999,999, and scientific notation otherwise.
  showGFloat :: RealFloat a => Maybe Int -> a -> ShowS

  -- | Show a signed RealFloat value using standard decimal notation for arguments whose absolute value lies between 0.1 and 9,999,999, and scientific notation otherwise.
  showGFloatAlt :: RealFloat a => Maybe Int -> a -> ShowS

  -- | Show non-negative Integral numbers in base 16.
  showHex :: Integral a => a -> ShowS

  -- | Show a floating-point value in the hexadecimal format, similar to the %a specifier in C's printf.
  showHFloat :: RealFloat a => a -> ShowS

  -- | Show non-negative Integral numbers in base 10.
  showInt :: Integral a => a -> ShowS

  -- | Shows a non-negative Integral number using the base specified by the first argument, and the character representation specified by the second.
  showIntAtBase :: Integral a => a -> (Int -> Char) -> a -> ShowS

  -- | Show non-negative Integral numbers in base 8.
  showOct :: Integral a => a -> ShowS

  -- | Converts a possibly-negative Real value to a string.
  showSigned :: Real a => (a -> ShowS) -> Int -> a -> ShowS

  -- | Apply `Numeric.sin` at type `a -> a`.
  sin :: a -> a

  -- | Apply `Numeric.sinh` at type `a -> a`.
  sinh :: a -> a

  -- | Apply `Numeric.sqrt` at type `a -> a`.
  sqrt :: a -> a

  -- | Apply `Numeric.tan` at type `a -> a`.
  tan :: a -> a

  -- | Apply `Numeric.tanh` at type `a -> a`.
  tanh :: a -> a
