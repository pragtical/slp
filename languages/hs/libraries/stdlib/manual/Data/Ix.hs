-- | Import `Data.Ix` to use the exported functions from `base`.
module Data.Ix where

  -- | The position of a subscript in the subrange.
  index :: (a, a) -> a -> Int

  -- | Returns True the given subscript lies in the range defined the bounding pair.
  inRange :: (a, a) -> a -> Bool

  -- | The list of values in the subrange defined by a bounding pair.
  range :: (a, a) -> [a]

  -- | The size of the subrange defined by a bounding pair.
  rangeSize :: (a, a) -> Int
