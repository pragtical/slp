-- | Import `GHC.Ix` to use the exported functions from `base`.
module GHC.Ix where

  -- | The position of a subscript in the subrange.
  index :: (a, a) -> a -> Int

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Ix.html
  indexError :: Show a => (a, a) -> a -> String -> b

  -- | Returns True the given subscript lies in the range defined the bounding pair.
  inRange :: (a, a) -> a -> Bool

  -- | The list of values in the subrange defined by a bounding pair.
  range :: (a, a) -> [a]

  -- | The size of the subrange defined by a bounding pair.
  rangeSize :: (a, a) -> Int

  -- | Like index, but without checking that the value is in range.
  unsafeIndex :: (a, a) -> a -> Int

  -- | like rangeSize, but without checking that the upper bound is in range.
  unsafeRangeSize :: (a, a) -> Int
