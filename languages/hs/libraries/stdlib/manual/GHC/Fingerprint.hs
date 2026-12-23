-- | Import `GHC.Fingerprint` to use the exported functions from `base`.
module GHC.Fingerprint where

  -- | Apply `GHC.Fingerprint.fingerprint0` at type `Fingerprint`.
  fingerprint0 :: Fingerprint

  -- | Apply `GHC.Fingerprint.fingerprintData` at type `Ptr Word8 -> Int -> IO Fingerprint`.
  fingerprintData :: Ptr Word8 -> Int -> IO Fingerprint

  -- | Apply `GHC.Fingerprint.fingerprintFingerprints` at type `[Fingerprint] -> Fingerprint`.
  fingerprintFingerprints :: [Fingerprint] -> Fingerprint

  -- | Apply `GHC.Fingerprint.fingerprintString` at type `String -> Fingerprint`.
  fingerprintString :: String -> Fingerprint

  -- | Computes the hash of a given file. This function loops over the handle, running in constant memory.
  getFileHash :: FilePath -> IO Fingerprint
