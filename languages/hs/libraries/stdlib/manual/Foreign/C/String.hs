-- | Import `Foreign.C.String` to use the exported functions from `base`.
module Foreign.C.String where

  -- | Convert a C byte, representing a Latin-1 character, to the corresponding Haskell character.
  castCCharToChar :: CChar -> Char

  -- | Convert a Haskell character to a C character. This function is only safe on the first 256 characters.
  castCharToCChar :: Char -> CChar

  -- | Convert a Haskell character to a C signed char. This function is only safe on the first 256 characters.
  castCharToCSChar :: Char -> CSChar

  -- | Convert a Haskell character to a C unsigned char. This function is only safe on the first 256 characters.
  castCharToCUChar :: Char -> CUChar

  -- | Convert a C signed char, representing a Latin-1 character, to the corresponding Haskell character.
  castCSCharToChar :: CSChar -> Char

  -- | Convert a C unsigned char, representing a Latin-1 character, to the corresponding Haskell character.
  castCUCharToChar :: CUChar -> Char

  -- | These variants of the above functions are for use with C libraries that are ignorant of Unicode. These functions should be used with care, as a loss of information can occur.
  charIsRepresentable :: Char -> IO Bool

  -- | Marshal a Haskell string into a NUL terminated C string.
  newCAString :: String -> IO CString

  -- | Marshal a Haskell string into a C string (ie, character array) with explicit length information.
  newCAStringLen :: String -> IO CStringLen

  -- | Marshal a Haskell string into a NUL terminated C string.
  newCString :: String -> IO CString

  -- | Marshal a Haskell string into a C string (ie, character array) with explicit length information.
  newCStringLen :: String -> IO CStringLen

  -- | Marshal a Haskell string into a NUL terminated C wide string.
  newCWString :: String -> IO CWString

  -- | Marshal a Haskell string into a C wide string (ie, wide character array) with explicit length information.
  newCWStringLen :: String -> IO CWStringLen

  -- | Marshal a NUL terminated C string into a Haskell string.
  peekCAString :: CString -> IO String

  -- | Marshal a C string with explicit length into a Haskell string.
  peekCAStringLen :: CStringLen -> IO String

  -- | Marshal a NUL terminated C string into a Haskell string.
  peekCString :: CString -> IO String

  -- | Marshal a C string with explicit length into a Haskell string.
  peekCStringLen :: CStringLen -> IO String

  -- | Marshal a NUL terminated C wide string into a Haskell string.
  peekCWString :: CWString -> IO String

  -- | Marshal a C wide string with explicit length into a Haskell string.
  peekCWStringLen :: CWStringLen -> IO String

  -- | Marshal a Haskell string into a NUL terminated C string using temporary storage.
  withCAString :: String -> (CString -> IO a) -> IO a

  -- | Marshal a Haskell string into a C string (ie, character array) in temporary storage, with explicit length information.
  withCAStringLen :: String -> (CStringLen -> IO a) -> IO a

  -- | Marshal a Haskell string into a NUL terminated C string using temporary storage.
  withCString :: String -> (CString -> IO a) -> IO a

  -- | Marshal a Haskell string into a C string (ie, character array) in temporary storage, with explicit length information.
  withCStringLen :: String -> (CStringLen -> IO a) -> IO a

  -- | Marshal a Haskell string into a NUL terminated C wide string using temporary storage.
  withCWString :: String -> (CWString -> IO a) -> IO a

  -- | Marshal a Haskell string into a C wide string (i.e. wide character array) in temporary storage, with explicit length information.
  withCWStringLen :: String -> (CWStringLen -> IO a) -> IO a
