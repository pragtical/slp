-- | Import `GHC.IOArray` to use the exported functions from `base`.
module GHC.IOArray where

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IOArray.html
  boundsIOArray :: IOArray i e -> (i, i)

  -- | Build a new IOArray
  newIOArray :: Ix i => (i, i) -> e -> IO (IOArray i e)

  -- | Read a value from an IOArray
  readIOArray :: Ix i => IOArray i e -> i -> IO e

  -- | Read a value from an IOArray
  unsafeReadIOArray :: IOArray i e -> Int -> IO e

  -- | Write a new value into an IOArray
  unsafeWriteIOArray :: IOArray i e -> Int -> e -> IO ()

  -- | Write a new value into an IOArray
  writeIOArray :: Ix i => IOArray i e -> i -> e -> IO ()
