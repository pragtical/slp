-- | Import `GHC.Foreign` to use the exported functions from `base`.
module GHC.Foreign where

  -- | Determines whether a character can be accurately encoded in a CString.
  charIsRepresentable :: TextEncoding -> Char -> IO Bool

  -- | Marshal a Haskell string into a NUL terminated C string.
  newCString :: TextEncoding -> String -> IO CString

  -- | Marshal a Haskell string into a C string (ie, character array) with explicit length information.
  newCStringLen :: TextEncoding -> String -> IO CStringLen

  -- | Marshal a Haskell string into a NUL-terminated C string (ie, character array) with explicit length information.
  newCStringLen0 :: TextEncoding -> String -> IO CStringLen

  -- | Marshal a NUL terminated C string into a Haskell string.
  peekCString :: TextEncoding -> CString -> IO String

  -- | Marshal a C string with explicit length into a Haskell string.
  peekCStringLen :: TextEncoding -> CStringLen -> IO String

  -- | Marshal a Haskell string into a NUL terminated C string using temporary storage.
  withCString :: TextEncoding -> String -> (CString -> IO a) -> IO a

  -- | Marshal a Haskell string into a C string (ie, character array) in temporary storage, with explicit length information.
  withCStringLen :: TextEncoding -> String -> (CStringLen -> IO a) -> IO a

  -- | Marshal a Haskell string into a NUL-terminated C string (ie, character array) in temporary storage, with explicit length information.
  withCStringLen0 :: TextEncoding -> String -> (CStringLen -> IO a) -> IO a

  -- | Marshal a list of Haskell strings into an array of NUL terminated C strings using temporary storage.
  withCStringsLen :: TextEncoding -> [String] -> (Int -> Ptr CString -> IO a) -> IO a
