-- | Import `GHC.IO.Encoding.UTF32` to use the exported functions from `base`.
module GHC.IO.Encoding.UTF32 where

  -- | Apply `GHC.IO.Encoding.UTF32.utf32` at type `TextEncoding`.
  utf32 :: TextEncoding

  -- | Since: base-4.4.0.0
  mkUTF32 :: CodingFailureMode -> TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF32.utf32_decode` at type `IORef (Maybe DecodeBuffer#) -> DecodeBuffer#`.
  utf32_decode :: IORef (Maybe DecodeBuffer#) -> DecodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF32.utf32_encode` at type `IORef Bool -> EncodeBuffer#`.
  utf32_encode :: IORef Bool -> EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF32.utf32be` at type `TextEncoding`.
  utf32be :: TextEncoding

  -- | Since: base-4.4.0.0
  mkUTF32be :: CodingFailureMode -> TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF32.utf32be_decode` at type `DecodeBuffer#`.
  utf32be_decode :: DecodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF32.utf32be_encode` at type `EncodeBuffer#`.
  utf32be_encode :: EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF32.utf32le` at type `TextEncoding`.
  utf32le :: TextEncoding

  -- | Since: base-4.4.0.0
  mkUTF32le :: CodingFailureMode -> TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF32.utf32le_decode` at type `DecodeBuffer#`.
  utf32le_decode :: DecodeBuffer#

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Encoding-UTF32.html
  utf32le_encode :: EncodeBuffer#
