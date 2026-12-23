-- | Import `Data.Ord` to use the exported functions from `base`.
module Data.Ord where

  -- | Function for ensuring the value a is within the inclusive bounds given by low and high. If it is, a is returned unchanged. The result is otherwise low if a <= low, or high if high <= a.
  clamp :: Ord a => (a, a) -> a -> a

  -- | Apply `Data.Ord.compare` at type `a -> a -> Ordering`.
  compare :: a -> a -> Ordering

  -- | Useful combinator for use in conjunction with the xxxBy family of functions from Data.List, for example:
  comparing :: Ord a => (b -> a) -> b -> b -> Ordering

  -- | Since: base-4.14.0.0
  getDown :: Down -> a

  -- | Apply `Data.Ord.max` at type `a -> a -> a`.
  max :: a -> a -> a

  -- | Non-lexicographic ordering. This compares the lengths of the byte arrays first and uses a lexicographic ordering if the lengths are equal. Subject to change between major versions.
  min :: a -> a -> a
