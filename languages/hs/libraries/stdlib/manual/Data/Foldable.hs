-- | Import `Data.Foldable` to use the exported functions from `base`.
module Data.Foldable where

  -- | Determines whether all elements of the structure satisfy the predicate.
  all :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | and returns the conjunction of a container of Bools. For the result to be True, the container must be finite; False, however, results from a False value finitely far from the left end.
  and :: Foldable t => t Bool -> Bool

  -- | Determines whether any element of the structure satisfies the predicate.
  any :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | The sum of a collection of actions using (<|>), generalizing concat.
  asum :: (Foldable t, Alternative f) => t (f a) -> f a

  -- | The concatenation of all the elements of a container of lists.
  concat :: Foldable t => t [a] -> [a]

  -- | Map a function over all the elements of a container and concatenate the resulting lists.
  concatMap :: Foldable t => (a -> [b]) -> t a -> [b]

  -- | Does the element occur in the structure?
  elem :: Eq a => a -> t a -> Bool

  -- | The find function takes a predicate and a structure and returns the leftmost element of the structure matching the predicate, or Nothing if there is no such element.
  find :: Foldable t => (a -> Bool) -> t a -> Maybe a

  -- | Given a structure with elements whose type is a Monoid, combine them via the monoid's (<>) operator. This fold is right-associative and lazy in the accumulator. When you need a strict left-associative fold, use foldMap' instead, with id as the map.
  fold :: Monoid m => t m -> m

  -- | Left-associative fold of a structure, lazy in the accumulator. This is rarely what you want, but can work well for structures with efficient right-to-left sequencing and an operator that is lazy in its left argument.
  foldl :: (b -> a -> b) -> b -> t a -> b

  -- | Left-associative fold of a structure but with strict application of the operator.
  foldl' :: (b -> a -> b) -> b -> t a -> b

  -- | A variant of foldl that has no base case, and thus may only be applied to non-empty structures.
  foldl1 :: (a -> a -> a) -> t a -> a

  -- | Left-to-right monadic fold over the elements of a structure.
  foldlM :: (Foldable t, Monad m) => (b -> a -> m b) -> b -> t a -> m b

  -- | Map each element of the structure into a monoid, and combine the results with (<>). This fold is right-associative and lazy in the accumulator. For strict left-associative folds consider foldMap' instead.
  foldMap :: Monoid m => (a -> m) -> t a -> m

  -- | A left-associative variant of foldMap that is strict in the accumulator. Use this method for strict reduction when partial results are merged via (<>).
  foldMap' :: Monoid m => (a -> m) -> t a -> m

  -- | Right-associative fold of a structure, lazy in the accumulator.
  foldr :: (a -> b -> b) -> b -> t a -> b

  -- | foldr' is a variant of foldr that performs strict reduction from right to left, i.e. starting with the right-most element. The input structure must be finite, otherwise foldr' runs out of space (diverges).
  foldr' :: (a -> b -> b) -> b -> t a -> b

  -- | A variant of foldr that has no base case, and thus may only be applied to non-empty structures.
  foldr1 :: (a -> a -> a) -> t a -> a

  -- | Right-to-left monadic fold over the elements of a structure.
  foldrM :: (Foldable t, Monad m) => (a -> b -> m b) -> b -> t a -> m b

  -- | for_ is traverse_ with its arguments flipped. For a version that doesn't ignore the results see for. This is forM_ generalised to Applicative actions.
  for_ :: (Foldable t, Applicative f) => t a -> (a -> f b) -> f ()

  -- | forM_ is mapM_ with its arguments flipped. For a version that doesn't ignore the results see forM.
  forM_ :: (Foldable t, Monad m) => t a -> (a -> m b) -> m ()

  -- | Returns the size/length of a finite structure as an Int. The default implementation just counts elements starting with the leftmost. Instances for structures that can compute the element count faster than via element-by-element counting, should provide a specialised implementation.
  length :: t a -> Int

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and ignore the results. For a version that doesn't ignore the results see mapM.
  mapM_ :: (Foldable t, Monad m) => (a -> m b) -> t a -> m ()

  -- | The largest element of a non-empty structure. This function is equivalent to foldr1 max, and its behavior on structures with multiple largest elements depends on the relevant implementation of max. For the default implementation of max (max x y = if x <= y then y else x), structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen (this is equivalent to maximumBy compare).
  maximum :: Ord a => t a -> a

  -- | The largest element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen.
  maximumBy :: Foldable t => (a -> a -> Ordering) -> t a -> a

  -- | The least element of a non-empty structure. This function is equivalent to foldr1 min, and its behavior on structures with multiple largest elements depends on the relevant implementation of min. For the default implementation of min (min x y = if x <= y then x else y), structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen (this is equivalent to minimumBy compare).
  minimum :: Ord a => t a -> a

  -- | The least element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen.
  minimumBy :: Foldable t => (a -> a -> Ordering) -> t a -> a

  -- | The sum of a collection of actions using (<|>), generalizing concat.
  msum :: (Foldable t, MonadPlus m) => t (m a) -> m a

  -- | notElem is the negation of elem.
  notElem :: (Foldable t, Eq a) => a -> t a -> Bool

  -- | Test whether the structure is empty. The default implementation is Left-associative and lazy in both the initial element and the accumulator. Thus optimised for structures where the first element can be accessed in constant time. Structures where this is not the case should have a non-default implementation.
  null :: t a -> Bool

  -- | or returns the disjunction of a container of Bools. For the result to be False, the container must be finite; True, however, results from a True value finitely far from the left end.
  or :: Foldable t => t Bool -> Bool

  -- | The product function computes the product of the numbers of a structure.
  product :: Num a => t a -> a

  -- | Evaluate each monadic action in the structure from left to right, and ignore the results. For a version that doesn't ignore the results see sequence.
  sequence_ :: (Foldable t, Monad m) => t (m a) -> m ()

  -- | Evaluate each action in the structure from left to right, and ignore the results. For a version that doesn't ignore the results see sequenceA.
  sequenceA_ :: (Foldable t, Applicative f) => t (f a) -> f ()

  -- | The sum function computes the sum of the numbers of a structure.
  sum :: Num a => t a -> a

  -- | List of elements of a structure, from left to right. If the entire list is intended to be reduced via a fold, just fold the structure directly bypassing the list.
  toList :: t a -> [a]

  -- | Map each element of a structure to an Applicative action, evaluate these actions from left to right, and ignore the results. For a version that doesn't ignore the results see traverse.
  traverse_ :: (Foldable t, Applicative f) => (a -> f b) -> t a -> f ()
