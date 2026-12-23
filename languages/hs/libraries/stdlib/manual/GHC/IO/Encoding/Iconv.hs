-- | Import `GHC.IO.Encoding.Iconv` to use the exported functions from `base`.
module GHC.IO.Encoding.Iconv where

  -- | Apply `GHC.IO.Encoding.Iconv.iconvEncoding` at type `String -> IO (Maybe TextEncoding)`.
  iconvEncoding :: String -> IO (Maybe TextEncoding)

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Encoding-Iconv.html
  localeEncodingName :: String

  -- | Construct an iconv-based TextEncoding for the given character set and CodingFailureMode.
  mkIconvEncoding :: CodingFailureMode -> String -> IO (Maybe TextEncoding)
