-- | Import `GHC.IO.FD` to use the exported functions from `base`.
module GHC.IO.FD where

  -- | Make a FD from an existing file descriptor. Fails if the FD refers to a directory. If the FD refers to a file, mkFD locks the file according to the Haskell 2010 single writer/multiple reader locking semantics (this is why we need the IOMode argument too).
  mkFD :: CInt -> IOMode -> Maybe (IODeviceType, CDev, CIno) -> Bool -> Bool -> IO (FD, IODeviceType)

  -- | Open a file and make an FD for it. Truncates the file to zero size when the IOMode is WriteMode. This function is difficult to use without potentially leaking the file descriptor on exception. In particular, it must be used with exceptions masked, which is a bit rude because the thread will be uninterruptible while the file path is being encoded. Use openFileWith instead.
  openFile :: FilePath -> IOMode -> Bool -> IO (FD, IODeviceType)

  -- | Open a file and make an FD for it. Truncates the file to zero size when the IOMode is WriteMode.
  openFileWith :: FilePath -> IOMode -> Bool -> (FD -> IODeviceType -> IO r) -> ((forall x. IO x -> IO x) -> r -> IO s) -> IO s

  -- | Apply `GHC.IO.FD.readRawBufferPtr` at type `String -> FD -> Ptr Word8 -> Int -> CSize -> IO Int`.
  readRawBufferPtr :: String -> FD -> Ptr Word8 -> Int -> CSize -> IO Int

  -- | Apply `GHC.IO.FD.readRawBufferPtrNoBlock` at type `String -> FD -> Ptr Word8 -> Int -> CSize -> IO Int`.
  readRawBufferPtrNoBlock :: String -> FD -> Ptr Word8 -> Int -> CSize -> IO Int

  -- | Apply `GHC.IO.FD.release` at type `FD -> IO ()`.
  release :: FD -> IO ()

  -- | Apply `GHC.IO.FD.setNonBlockingMode` at type `FD -> Bool -> IO FD`.
  setNonBlockingMode :: FD -> Bool -> IO FD

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-FD.html
  stderr :: FD

  -- | Apply `GHC.IO.FD.stdin` at type `FD`.
  stdin :: FD

  -- | Apply `GHC.IO.FD.stdout` at type `FD`.
  stdout :: FD

  -- | Apply `GHC.IO.FD.writeRawBufferPtr` at type `String -> FD -> Ptr Word8 -> Int -> CSize -> IO CInt`.
  writeRawBufferPtr :: String -> FD -> Ptr Word8 -> Int -> CSize -> IO CInt

  -- | Apply `GHC.IO.FD.fdFD` at type `FD -> !CInt`.
  fdFD :: FD -> !CInt

  -- | On Unix we need to know whether this FD has O_NONBLOCK set. If it has, then we can use more efficient routines (namely, unsafe FFI) to read/write to it. Otherwise safe FFI is used.
  fdIsNonBlocking :: FD -> !Int
