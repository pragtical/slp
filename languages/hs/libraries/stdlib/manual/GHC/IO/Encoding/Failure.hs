-- | Import `GHC.IO.Encoding.Failure` to use the exported functions from `base`.
module GHC.IO.Encoding.Failure where

  -- | Apply `GHC.IO.Encoding.Failure.codingFailureModeSuffix` at type `CodingFailureMode -> String`.
  codingFailureModeSuffix :: CodingFailureMode -> String

  -- | Some characters are actually "surrogate" codepoints defined for use in UTF-16. We need to signal an invalid character if we detect them when encoding a sequence of Chars into Word8s because they won't give valid Unicode.
  isSurrogate :: Char -> Bool

  -- | Apply `GHC.IO.Encoding.Failure.recoverDecode` at type `CodingFailureMode -> Buffer Word8 -> Buffer Char -> IO (Buffer Word8, Buffer Char)`.
  recoverDecode :: CodingFailureMode -> Buffer Word8 -> Buffer Char -> IO (Buffer Word8, Buffer Char)

  -- | Apply `GHC.IO.Encoding.Failure.recoverEncode` at type `CodingFailureMode -> Buffer Char -> Buffer Word8 -> IO (Buffer Char, Buffer Word8)`.
  recoverEncode :: CodingFailureMode -> Buffer Char -> Buffer Word8 -> IO (Buffer Char, Buffer Word8)
