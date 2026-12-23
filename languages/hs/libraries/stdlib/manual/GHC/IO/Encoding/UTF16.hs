-- | Import `GHC.IO.Encoding.UTF16` to use the exported functions from `base`.
module GHC.IO.Encoding.UTF16 where

  -- | Since: base-4.4.0.0
  mkUTF16 :: CodingFailureMode -> TextEncoding

  -- | Since: base-4.4.0.0
  mkUTF16be :: CodingFailureMode -> TextEncoding

  -- | Since: base-4.4.0.0
  mkUTF16le :: CodingFailureMode -> TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF16.utf16` at type `TextEncoding`.
  utf16 :: TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF16.utf16_decode` at type `IORef (Maybe DecodeBuffer#) -> DecodeBuffer#`.
  utf16_decode :: IORef (Maybe DecodeBuffer#) -> DecodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF16.utf16_encode` at type `IORef Bool -> EncodeBuffer#`.
  utf16_encode :: IORef Bool -> EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF16.utf16be` at type `TextEncoding`.
  utf16be :: TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF16.utf16be_decode` at type `DecodeBuffer#`.
  utf16be_decode :: DecodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF16.utf16be_encode` at type `EncodeBuffer#`.
  utf16be_encode :: EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.UTF16.utf16le` at type `TextEncoding`.
  utf16le :: TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF16.utf16le_decode` at type `DecodeBuffer#`.
  utf16le_decode :: DecodeBuffer#

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Encoding-UTF16.html
  utf16le_encode :: EncodeBuffer#
