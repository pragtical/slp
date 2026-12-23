-- | Import `GHC.IO.StdHandles` to use the exported functions from `base`.
module GHC.IO.StdHandles where

  -- | The computation openBinaryFile path mode returns a file handle that can be used to interact with the binary file.
  openBinaryFile :: FilePath -> IOMode -> IO Handle

  -- | The computation openFile path mode returns a file handle that can be used to interact with the file.
  openFile :: FilePath -> IOMode -> IO Handle

  -- | Apply `GHC.IO.StdHandles.openFileBlocking` at type `FilePath -> IOMode -> IO Handle`.
  openFileBlocking :: FilePath -> IOMode -> IO Handle

  -- | stderr is a handle managing the programs standard error.
  stderr :: Handle

  -- | stdin is a handle managing the programs standard input.
  stdin :: Handle

  -- | stdout is a handle managing the programs standard output.
  stdout :: Handle

  -- | The computation withBinaryFile path mode action opens the binary file and runs action with the obtained handle before closing the binary file.
  withBinaryFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | The computation withFile path mode action opens the file and runs action with the obtained handle before closing the file.
  withFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-StdHandles.html
  withFileBlocking :: FilePath -> IOMode -> (Handle -> IO r) -> IO r
