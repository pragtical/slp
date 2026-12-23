-- | Import `Data.Word` to use the exported functions from `base`.
module Data.Word where

  -- | Reverse the order of the bits in a Word16.
  bitReverse16 :: Word16 -> Word16

  -- | Reverse the order of the bits in a Word32.
  bitReverse32 :: Word32 -> Word32

  -- | Reverse the order of the bits in a Word64.
  bitReverse64 :: Word64 -> Word64

  -- | Reverse the order of the bits in a Word8.
  bitReverse8 :: Word8 -> Word8

  -- | Reverse order of bytes in Word16.
  byteSwap16 :: Word16 -> Word16

  -- | Reverse order of bytes in Word32.
  byteSwap32 :: Word32 -> Word32

  -- | Reverse order of bytes in Word64.
  byteSwap64 :: Word64 -> Word64
