-- | Import `GHC.Encoding.UTF8` to use the exported functions from `base`.
module GHC.Encoding.UTF8 where

  -- | Decode a single codepoint starting at the given Ptr.
  utf8DecodeCharPtr :: Ptr Word8 -> (Char, Int)

  -- | Apply `GHC.Encoding.UTF8.utf8DecodeForeignPtr` at type `ForeignPtr Word8 -> Int -> Int -> [Char]`.
  utf8DecodeForeignPtr :: ForeignPtr Word8 -> Int -> Int -> [Char]

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Encoding-UTF8.html
  utf8EncodedLength :: String -> Int

  -- | Apply `GHC.Encoding.UTF8.utf8EncodePtr` at type `Ptr Word8 -> String -> IO ()`.
  utf8EncodePtr :: Ptr Word8 -> String -> IO ()
