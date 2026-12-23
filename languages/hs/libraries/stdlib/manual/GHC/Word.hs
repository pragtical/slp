-- | Import `GHC.Word` to use the exported functions from `base`.
module GHC.Word where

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

  -- | Apply `GHC.Word.eqWord` at type `Word -> Word -> Bool`.
  eqWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.eqWord16` at type `Word16 -> Word16 -> Bool`.
  eqWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.eqWord32` at type `Word32 -> Word32 -> Bool`.
  eqWord32 :: Word32 -> Word32 -> Bool

  -- | Apply `GHC.Word.eqWord64` at type `Word64 -> Word64 -> Bool`.
  eqWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.eqWord8` at type `Word8 -> Word8 -> Bool`.
  eqWord8 :: Word8 -> Word8 -> Bool

  -- | Apply `GHC.Word.geWord` at type `Word -> Word -> Bool`.
  geWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.geWord16` at type `Word16 -> Word16 -> Bool`.
  geWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.geWord32` at type `Word32 -> Word32 -> Bool`.
  geWord32 :: Word32 -> Word32 -> Bool

  -- | Apply `GHC.Word.geWord64` at type `Word64 -> Word64 -> Bool`.
  geWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.geWord8` at type `Word8 -> Word8 -> Bool`.
  geWord8 :: Word8 -> Word8 -> Bool

  -- | Apply `GHC.Word.gtWord` at type `Word -> Word -> Bool`.
  gtWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.gtWord16` at type `Word16 -> Word16 -> Bool`.
  gtWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.gtWord32` at type `Word32 -> Word32 -> Bool`.
  gtWord32 :: Word32 -> Word32 -> Bool

  -- | Apply `GHC.Word.gtWord64` at type `Word64 -> Word64 -> Bool`.
  gtWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.gtWord8` at type `Word8 -> Word8 -> Bool`.
  gtWord8 :: Word8 -> Word8 -> Bool

  -- | Apply `GHC.Word.leWord` at type `Word -> Word -> Bool`.
  leWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.leWord16` at type `Word16 -> Word16 -> Bool`.
  leWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.leWord32` at type `Word32 -> Word32 -> Bool`.
  leWord32 :: Word32 -> Word32 -> Bool

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Word.html
  leWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.leWord8` at type `Word8 -> Word8 -> Bool`.
  leWord8 :: Word8 -> Word8 -> Bool

  -- | Apply `GHC.Word.ltWord` at type `Word -> Word -> Bool`.
  ltWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.ltWord16` at type `Word16 -> Word16 -> Bool`.
  ltWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.ltWord32` at type `Word32 -> Word32 -> Bool`.
  ltWord32 :: Word32 -> Word32 -> Bool

  -- | Apply `GHC.Word.ltWord64` at type `Word64 -> Word64 -> Bool`.
  ltWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.ltWord8` at type `Word8 -> Word8 -> Bool`.
  ltWord8 :: Word8 -> Word8 -> Bool

  -- | Apply `GHC.Word.neWord` at type `Word -> Word -> Bool`.
  neWord :: Word -> Word -> Bool

  -- | Apply `GHC.Word.neWord16` at type `Word16 -> Word16 -> Bool`.
  neWord16 :: Word16 -> Word16 -> Bool

  -- | Apply `GHC.Word.neWord32` at type `Word32 -> Word32 -> Bool`.
  neWord32 :: Word32 -> Word32 -> Bool

  -- | Apply `GHC.Word.neWord64` at type `Word64 -> Word64 -> Bool`.
  neWord64 :: Word64 -> Word64 -> Bool

  -- | Apply `GHC.Word.neWord8` at type `Word8 -> Word8 -> Bool`.
  neWord8 :: Word8 -> Word8 -> Bool
