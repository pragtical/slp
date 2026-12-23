-- | Import `Data.Bits` to use the exported functions from `base`.
module Data.Bits where

  -- | bit i is a value with the ith bit set and all other bits clear.
  bit :: Int -> a

  -- | Default implementation for bit.
  bitDefault :: (Bits a, Num a) => Int -> a

  -- | Deprecated: Use bitSizeMaybe or finiteBitSize instead
  bitSize :: a -> Int

  -- | Return the number of bits in the type of the argument. The actual value of the argument is ignored. Returns Nothing for types that do not have a fixed bitsize, like Integer.
  bitSizeMaybe :: a -> Maybe Int

  -- | x `clearBit` i is the same as x .&. complement (bit i)
  clearBit :: a -> Int -> a

  -- | Reverse all the bits in the argument
  complement :: a -> a

  -- | x `complementBit` i is the same as x `xor` bit i
  complementBit :: a -> Int -> a

  -- | Count number of zero bits preceding the most significant set bit.
  countLeadingZeros :: b -> Int

  -- | Count number of zero bits following the least significant set bit.
  countTrailingZeros :: b -> Int

  -- | Return the number of bits in the type of the argument. The actual value of the argument is ignored. Moreover, finiteBitSize is total, in contrast to the deprecated bitSize function it replaces.
  finiteBitSize :: b -> Int

  -- | Apply `Data.Bits.getAnd` at type `And -> a`.
  getAnd :: And -> a

  -- | Apply `Data.Bits.getIff` at type `Iff -> a`.
  getIff :: Iff -> a

  -- | Apply `Data.Bits.getIor` at type `Ior -> a`.
  getIor :: Ior -> a

  -- | Apply `Data.Bits.getXor` at type `Xor -> a`.
  getXor :: Xor -> a

  -- | Return True if the argument is a signed type. The actual value of the argument is ignored
  isSigned :: a -> Bool

  -- | A more concise version of complement zeroBits.
  oneBits :: FiniteBits a => a

  -- | Return the number of set bits in the argument. This number is known as the population count or the Hamming weight.
  popCount :: a -> Int

  -- | Default implementation for popCount.
  popCountDefault :: (Bits a, Num a) => a -> Int

  -- | rotate x i rotates x left by i bits if i is positive, or right by -i bits otherwise.
  rotate :: a -> Int -> a

  -- | Rotate the argument left by the specified number of bits (which must be non-negative).
  rotateL :: a -> Int -> a

  -- | Rotate the argument right by the specified number of bits (which must be non-negative).
  rotateR :: a -> Int -> a

  -- | x `setBit` i is the same as x .|. bit i
  setBit :: a -> Int -> a

  -- | shift x i shifts x left by i bits if i is positive, or right by -i bits otherwise. Right shifts perform sign extension on signed number types; i.e. they fill the top bits with 1 if the x is negative and with 0 otherwise.
  shift :: a -> Int -> a

  -- | Shift the argument left by the specified number of bits (which must be non-negative). Some instances may throw an Overflow exception if given a negative input.
  shiftL :: a -> Int -> a

  -- | Shift the first argument right by the specified number of bits. The result is undefined for negative shift amounts and shift amounts greater or equal to the bitSize. Some instances may throw an Overflow exception if given a negative input.
  shiftR :: a -> Int -> a

  -- | x `testBit` i is the same as x .&. bit n /= 0
  testBit :: a -> Int -> Bool

  -- | Default implementation for testBit.
  testBitDefault :: (Bits a, Num a) => a -> Int -> Bool

  -- | Attempt to convert an Integral type a to an Integral type b using the size of the types as measured by Bits methods.
  toIntegralSized :: (Integral a, Integral b, Bits a, Bits b) => a -> Maybe b

  -- | Shift the argument left by the specified number of bits. The result is undefined for negative shift amounts and shift amounts greater or equal to the bitSize.
  unsafeShiftL :: a -> Int -> a

  -- | Shift the first argument right by the specified number of bits, which must be non-negative and smaller than the number of bits in the type.
  unsafeShiftR :: a -> Int -> a

  -- | Bitwise "xor"
  xor :: a -> a -> a

  -- | zeroBits is the value with all bits unset.
  zeroBits :: a
