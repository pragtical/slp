-- | Import `GHC.IO.Encoding.UTF8` to use the exported functions from `base`.
module GHC.IO.Encoding.UTF8 where

  -- | Since: base-4.4.0.0
  mkUTF8 :: CodingFailureMode -> TextEncoding

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Encoding-UTF8.html
  mkUTF8_bom :: CodingFailureMode -> TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF8.utf8` at type `TextEncoding`.
  utf8 :: TextEncoding

  -- | Apply `GHC.IO.Encoding.UTF8.utf8_bom` at type `TextEncoding`.
  utf8_bom :: TextEncoding
