-- | Import `GHC.IO.SubSystem` to use the exported functions from `base`.
module GHC.IO.SubSystem where

  -- | Conditionally execute an action depending on the configured I/O subsystem. On POSIX systems always execute the first action. On Windows execute the second action if WINIO as active, otherwise fall back to the first action.
  conditional :: a -> a -> a

  -- | The IoSubSystem in use.
  ioSubSystem :: IoSubSystem

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-SubSystem.html
  isWindowsNativeIO :: Bool

  -- | Apply `GHC.IO.SubSystem.whenIoSubSystem` at type `IoSubSystem -> IO () -> IO ()`.
  whenIoSubSystem :: IoSubSystem -> IO () -> IO ()

  -- | Apply `GHC.IO.SubSystem.withIoSubSystem` at type `(IoSubSystem -> IO a) -> IO a`.
  withIoSubSystem :: (IoSubSystem -> IO a) -> IO a

  -- | Apply `GHC.IO.SubSystem.withIoSubSystem'` at type `(IoSubSystem -> a) -> a`.
  withIoSubSystem' :: (IoSubSystem -> a) -> a
