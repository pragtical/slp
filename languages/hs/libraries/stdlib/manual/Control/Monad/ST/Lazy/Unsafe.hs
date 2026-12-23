-- | Import `Control.Monad.ST.Lazy.Unsafe` to use the exported functions from `base`.
module Control.Monad.ST.Lazy.Unsafe where

  -- | Apply `Control.Monad.ST.Lazy.Unsafe.unsafeInterleaveST` at type `ST s a -> ST s a`.
  unsafeInterleaveST :: ST s a -> ST s a

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Control-Monad-ST-Lazy-Unsafe.html
  unsafeIOToST :: IO a -> ST s a
