-- | Import `Data.Either` to use the exported functions from `base`.
module Data.Either where

  -- | Case analysis for the Either type. If the value is Left a, apply the first function to a; if it is Right b, apply the second function to b.
  either :: (a -> c) -> (b -> c) -> Either a b -> c

  -- | Return the contents of a Left-value or a default value otherwise.
  fromLeft :: a -> Either a b -> a

  -- | Return the contents of a Right-value or a default value otherwise.
  fromRight :: b -> Either a b -> b

  -- | Return True if the given value is a Left-value, False otherwise.
  isLeft :: Either a b -> Bool

  -- | Return True if the given value is a Right-value, False otherwise.
  isRight :: Either a b -> Bool

  -- | Extracts from a list of Either all the Left elements. All the Left elements are extracted in order.
  lefts :: [Either a b] -> [a]

  -- | Partitions a list of Either into two lists. All the Left elements are extracted, in order, to the first component of the output. Similarly the Right elements are extracted to the second component of the output.
  partitionEithers :: [Either a b] -> ([a], [b])

  -- | Extracts from a list of Either all the Right elements. All the Right elements are extracted in order.
  rights :: [Either a b] -> [b]
