-- | Import `GHC.IO.Encoding.Latin1` to use the exported functions from `base`.
module GHC.IO.Encoding.Latin1 where

  -- | Since: base-4.9.0.0
  ascii :: TextEncoding

  -- | Apply `GHC.IO.Encoding.Latin1.ascii_decode` at type `DecodeBuffer#`.
  ascii_decode :: DecodeBuffer#

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Encoding-Latin1.html
  ascii_encode :: EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.Latin1.latin1` at type `TextEncoding`.
  latin1 :: TextEncoding

  -- | Apply `GHC.IO.Encoding.Latin1.latin1_checked` at type `TextEncoding`.
  latin1_checked :: TextEncoding

  -- | Apply `GHC.IO.Encoding.Latin1.latin1_checked_encode` at type `EncodeBuffer#`.
  latin1_checked_encode :: EncodeBuffer#

  -- | Apply `GHC.IO.Encoding.Latin1.latin1_decode` at type `DecodeBuffer#`.
  latin1_decode :: DecodeBuffer#

  -- | Apply `GHC.IO.Encoding.Latin1.latin1_encode` at type `EncodeBuffer#`.
  latin1_encode :: EncodeBuffer#

  -- | Since: base-4.9.0.0
  mkAscii :: CodingFailureMode -> TextEncoding

  -- | Since: base-4.4.0.0
  mkLatin1 :: CodingFailureMode -> TextEncoding

  -- | Since: base-4.4.0.0
  mkLatin1_checked :: CodingFailureMode -> TextEncoding
