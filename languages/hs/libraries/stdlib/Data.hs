-- | Namespace for collection modules in the standard libraries.
module Data where

  import Data.List
-- | Ordered sequence of values. Check for an empty list before taking its first element.
  module List where

-- | Order elements using the supplied comparison or the default ordering.
    sort :: Ord a => [a] -> [a]

-- | Insert the separator between adjacent lists and concatenate the result.
    intercalate :: [a] -> [[a]] -> [a]
