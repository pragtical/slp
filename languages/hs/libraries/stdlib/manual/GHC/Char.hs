-- | Import `GHC.Char` to use the exported functions from `base`.
module GHC.Char where

  -- | The toEnum method restricted to the type Char.
  chr :: Int -> Char

  -- | Apply `GHC.Char.eqChar` at type `Char -> Char -> Bool`.
  eqChar :: Char -> Char -> Bool

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Char.html
  neChar :: Char -> Char -> Bool
