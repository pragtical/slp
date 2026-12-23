-- | Import `Data.Foldable1` to use the exported functions from `base`.
module Data.Foldable1 where

  -- | Given a structure with elements whose type is a Semigroup, combine them via the semigroup's (<>) operator. This fold is right-associative and lazy in the accumulator. When you need a strict left-associative fold, use foldMap1' instead, with id as the map.
  fold1 :: Semigroup m => t m -> m

  -- | A variant of foldlMap1 where the leftmost element maps to itself.
  foldl1 :: Foldable1 t => (a -> a -> a) -> t a -> a

  -- | A variant of foldlMap1' where the leftmost element maps to itself.
  foldl1' :: Foldable1 t => (a -> a -> a) -> t a -> a

  -- | Monadic fold over the elements of a non-empty structure, associating to the left, i.e. from left to right.
  foldlM1 :: (Foldable1 t, Monad m) => (a -> a -> m a) -> t a -> m a

  -- | Left-associative fold of a structure, lazy in the accumulator. This is rarely what you want, but can work well for structures with efficient right-to-left sequencing and an operator that is lazy in its left argument.
  foldlMap1 :: (a -> b) -> (b -> a -> b) -> t a -> b

  -- | Left-associative fold of a structure but with strict application of the operator.
  foldlMap1' :: (a -> b) -> (b -> a -> b) -> t a -> b

  -- | Map variant of foldlM1.
  foldlMapM1 :: (Foldable1 t, Monad m) => (a -> m b) -> (b -> a -> m b) -> t a -> m b

  -- | Map each element of the structure to a semigroup, and combine the results with (<>). This fold is right-associative and lazy in the accumulator. For strict left-associative folds consider foldMap1' instead.
  foldMap1 :: Semigroup m => (a -> m) -> t a -> m

  -- | A left-associative variant of foldMap1 that is strict in the accumulator. Use this for strict reduction when partial results are merged via (<>).
  foldMap1' :: Semigroup m => (a -> m) -> t a -> m

  -- | A variant of foldrMap1 where the rightmost element maps to itself.
  foldr1 :: Foldable1 t => (a -> a -> a) -> t a -> a

  -- | A variant of foldrMap1' where the rightmost element maps to itself.
  foldr1' :: Foldable1 t => (a -> a -> a) -> t a -> a

  -- | Monadic fold over the elements of a non-empty structure, associating to the right, i.e. from right to left.
  foldrM1 :: (Foldable1 t, Monad m) => (a -> a -> m a) -> t a -> m a

  -- | Right-associative fold of a structure, lazy in the accumulator.
  foldrMap1 :: (a -> b) -> (a -> b -> b) -> t a -> b

  -- | foldrMap1' is a variant of foldrMap1 that performs strict reduction from right to left, i.e. starting with the right-most element. The input structure must be finite, otherwise foldrMap1' runs out of space (diverges).
  foldrMap1' :: (a -> b) -> (a -> b -> b) -> t a -> b

  -- | Map variant of foldrM1.
  foldrMapM1 :: (Foldable1 t, Monad m) => (a -> m b) -> (a -> b -> m b) -> t a -> m b

  -- | The first element of a non-empty structure.
  head :: t a -> a

  -- | Insert an m between each pair of t m.
  intercalate1 :: (Foldable1 t, Semigroup m) => m -> t m -> m

  -- | The last element of a non-empty structure.
  last :: t a -> a

  -- | The largest element of a non-empty structure. This function is equivalent to foldr1 max, and its behavior on structures with multiple largest elements depends on the relevant implementation of max. For the default implementation of max (max x y = if x <= y then y else x), structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen (this is equivalent to maximumBy compare).
  maximum :: Ord a => t a -> a

  -- | The largest element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen.
  maximumBy :: Foldable1 t => (a -> a -> Ordering) -> t a -> a

  -- | The least element of a non-empty structure. This function is equivalent to foldr1 min, and its behavior on structures with multiple largest elements depends on the relevant implementation of min. For the default implementation of min (min x y = if x <= y then x else y), structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen (this is equivalent to minimumBy compare).
  minimum :: Ord a => t a -> a

  -- | The least element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen.
  minimumBy :: Foldable1 t => (a -> a -> Ordering) -> t a -> a

  -- | NonEmpty list of elements of a structure, from left to right.
  toNonEmpty :: t a -> NonEmpty a
