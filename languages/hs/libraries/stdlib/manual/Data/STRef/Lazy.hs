-- | Import `Data.STRef.Lazy` to use the exported functions from `base`.
module Data.STRef.Lazy where

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Data-STRef-Lazy.html
  modifySTRef :: STRef s a -> (a -> a) -> ST s ()

  -- | Apply `Data.STRef.Lazy.newSTRef` at type `a -> ST s (STRef s a)`.
  newSTRef :: a -> ST s (STRef s a)

  -- | Apply `Data.STRef.Lazy.readSTRef` at type `STRef s a -> ST s a`.
  readSTRef :: STRef s a -> ST s a

  -- | Apply `Data.STRef.Lazy.writeSTRef` at type `STRef s a -> a -> ST s ()`.
  writeSTRef :: STRef s a -> a -> ST s ()
