-- | Import `Data.Bifoldable` to use the exported functions from `base`.
module Data.Bifoldable where

  -- | Determines whether all elements of the structure satisfy their appropriate predicate argument. Empty structures yield True.
  biall :: Bifoldable t => (a -> Bool) -> (b -> Bool) -> t a b -> Bool

  -- | biand returns the conjunction of a container of Bools. For the result to be True, the container must be finite; False, however, results from a False value finitely far from the left end.
  biand :: Bifoldable t => t Bool Bool -> Bool

  -- | Determines whether any element of the structure satisfies its appropriate predicate argument. Empty structures yield False.
  biany :: Bifoldable t => (a -> Bool) -> (b -> Bool) -> t a b -> Bool

  -- | The sum of a collection of actions, generalizing biconcat.
  biasum :: (Bifoldable t, Alternative f) => t (f a) (f a) -> f a

  -- | Reduces a structure of lists to the concatenation of those lists.
  biconcat :: Bifoldable t => t [a] [a] -> [a]

  -- | Given a means of mapping the elements of a structure to lists, computes the concatenation of all such lists in order.
  biconcatMap :: Bifoldable t => (a -> [c]) -> (b -> [c]) -> t a b -> [c]

  -- | Does the element occur in the structure?
  bielem :: (Bifoldable t, Eq a) => a -> t a a -> Bool

  -- | The bifind function takes a predicate and a structure and returns the leftmost element of the structure matching the predicate, or Nothing if there is no such element.
  bifind :: Bifoldable t => (a -> Bool) -> t a a -> Maybe a

  -- | Combines the elements of a structure using a monoid.
  bifold :: Monoid m => p m m -> m

  -- | Combines the elements of a structure in a left associative manner. Given a hypothetical function toEitherList :: p a b -> [Either a b] yielding a list of all elements of a structure in order, the following would hold:
  bifoldl :: (c -> a -> c) -> (c -> b -> c) -> c -> p a b -> c

  -- | As bifoldl, but strict in the result of the reduction functions at each step.
  bifoldl' :: Bifoldable t => (a -> b -> a) -> (a -> c -> a) -> a -> t b c -> a

  -- | A variant of bifoldl that has no base case, and thus may only be applied to non-empty structures.
  bifoldl1 :: Bifoldable t => (a -> a -> a) -> t a a -> a

  -- | Left associative monadic bifold over a structure.
  bifoldlM :: (Bifoldable t, Monad m) => (a -> b -> m a) -> (a -> c -> m a) -> a -> t b c -> m a

  -- | Combines the elements of a structure, given ways of mapping them to a common monoid.
  bifoldMap :: Monoid m => (a -> m) -> (b -> m) -> p a b -> m

  -- | Combines the elements of a structure in a right associative manner. Given a hypothetical function toEitherList :: p a b -> [Either a b] yielding a list of all elements of a structure in order, the following would hold:
  bifoldr :: (a -> c -> c) -> (b -> c -> c) -> c -> p a b -> c

  -- | As bifoldr, but strict in the result of the reduction functions at each step.
  bifoldr' :: Bifoldable t => (a -> c -> c) -> (b -> c -> c) -> c -> t a b -> c

  -- | A variant of bifoldr that has no base case, and thus may only be applied to non-empty structures.
  bifoldr1 :: Bifoldable t => (a -> a -> a) -> t a a -> a

  -- | Right associative monadic bifold over a structure.
  bifoldrM :: (Bifoldable t, Monad m) => (a -> c -> m c) -> (b -> c -> m c) -> c -> t a b -> m c

  -- | As bitraverse_, but with the structure as the primary argument. For a version that doesn't ignore the results, see bifor.
  bifor_ :: (Bifoldable t, Applicative f) => t a b -> (a -> f c) -> (b -> f d) -> f ()

  -- | Alias for bifor_.
  biforM_ :: (Bifoldable t, Applicative f) => t a b -> (a -> f c) -> (b -> f d) -> f ()

  -- | Returns the size/length of a finite structure as an Int.
  bilength :: Bifoldable t => t a b -> Int

  -- | Collects the list of elements of a structure, from left to right.
  biList :: Bifoldable t => t a a -> [a]

  -- | Alias for bitraverse_.
  bimapM_ :: (Bifoldable t, Applicative f) => (a -> f c) -> (b -> f d) -> t a b -> f ()

  -- | The largest element of a non-empty structure. This function is equivalent to bifoldr1 max, and its behavior on structures with multiple largest elements depends on the relevant implementation of max. For the default implementation of max (max x y = if x <= y then y else x), structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen (this is equivalent to bimaximumBy compare).
  bimaximum :: (Bifoldable t, Ord a) => t a a -> a

  -- | The largest element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen.
  bimaximumBy :: Bifoldable t => (a -> a -> Ordering) -> t a a -> a

  -- | The least element of a non-empty structure. This function is equivalent to bifoldr1 min, and its behavior on structures with multiple least elements depends on the relevant implementation of min. For the default implementation of min (min x y = if x <= y then x else y), structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen (this is equivalent to biminimumBy compare).
  biminimum :: (Bifoldable t, Ord a) => t a a -> a

  -- | The least element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen.
  biminimumBy :: Bifoldable t => (a -> a -> Ordering) -> t a a -> a

  -- | Alias for biasum.
  bimsum :: (Bifoldable t, Alternative f) => t (f a) (f a) -> f a

  -- | binotElem is the negation of bielem.
  binotElem :: (Bifoldable t, Eq a) => a -> t a a -> Bool

  -- | Test whether the structure is empty.
  binull :: Bifoldable t => t a b -> Bool

  -- | bior returns the disjunction of a container of Bools. For the result to be False, the container must be finite; True, however, results from a True value finitely far from the left end.
  bior :: Bifoldable t => t Bool Bool -> Bool

  -- | The biproduct function computes the product of the numbers of a structure.
  biproduct :: (Bifoldable t, Num a) => t a a -> a

  -- | Evaluate each action in the structure from left to right, and ignore the results. For a version that doesn't ignore the results, see bisequence.
  bisequence_ :: (Bifoldable t, Applicative f) => t (f a) (f b) -> f ()

  -- | Alias for bisequence_.
  bisequenceA_ :: (Bifoldable t, Applicative f) => t (f a) (f b) -> f ()

  -- | The bisum function computes the sum of the numbers of a structure.
  bisum :: (Bifoldable t, Num a) => t a a -> a

  -- | Map each element of a structure using one of two actions, evaluate these actions from left to right, and ignore the results. For a version that doesn't ignore the results, see bitraverse.
  bitraverse_ :: (Bifoldable t, Applicative f) => (a -> f c) -> (b -> f d) -> t a b -> f ()
