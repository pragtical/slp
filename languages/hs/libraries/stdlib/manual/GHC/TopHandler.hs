-- | Import `GHC.TopHandler` to use the exported functions from `base`.
module GHC.TopHandler where

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-TopHandler.html
  flushStdHandles :: IO ()

  -- | Apply `GHC.TopHandler.reportError` at type `SomeException -> IO ()`.
  reportError :: SomeException -> IO ()

  -- | Apply `GHC.TopHandler.reportStackOverflow` at type `IO ()`.
  reportStackOverflow :: IO ()

  -- | runIO is wrapped around every foreign export and foreign import "wrapper" to mop up any uncaught exceptions. Thus, the result of running exitWith in a foreign-exported function is the same as in the main thread: it terminates the program.
  runIO :: IO a -> IO a

  -- | Like runIO, but in the event of an exception that causes an exit, we don't shut down the system cleanly, we just exit. This is useful in some cases, because the safe exit version will give other threads a chance to clean up first, which might shut down the system in a different way. For example, try
  runIOFastExit :: IO a -> IO a

  -- | runMainIO is wrapped around main (or whatever main is called in the program). It catches otherwise uncaught exceptions, and also flushes stdout/stderr before exiting.
  runMainIO :: IO a -> IO a

  -- | The same as runIO, but for non-IO computations. Used for wrapping foreign export and foreign import "wrapper" when these are used to export Haskell functions with non-IO types.
  runNonIO :: a -> IO a

  -- | Apply `GHC.TopHandler.topHandler` at type `SomeException -> IO a`.
  topHandler :: SomeException -> IO a

  -- | Apply `GHC.TopHandler.topHandlerFastExit` at type `SomeException -> IO a`.
  topHandlerFastExit :: SomeException -> IO a
