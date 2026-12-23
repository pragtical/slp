-- | Import `Data.Traversable` to use the exported functions from `base`.
module Data.Traversable where

  -- | This function may be used as a value for fmap in a Functor instance, provided that traverse is defined. (Using fmapDefault with a Traversable instance defined only by sequenceA will result in infinite recursion.)
  fmapDefault :: Traversable t => (a -> b) -> t a -> t b

  -- | This function may be used as a value for foldMap in a Foldable instance.
  foldMapDefault :: (Traversable t, Monoid m) => (a -> m) -> t a -> m

  -- | for is traverse with its arguments flipped. For a version that ignores the results see for_.
  for :: (Traversable t, Applicative f) => t a -> (a -> f b) -> f (t b)

  -- | forAccumM is mapAccumM with the arguments rearranged.
  forAccumM :: (Monad m, Traversable t) => s -> t a -> (s -> a -> m (s, b)) -> m (s, t b)

  -- | forM is mapM with its arguments flipped. For a version that ignores the results see forM_.
  forM :: (Traversable t, Monad m) => t a -> (a -> m b) -> m (t b)

  -- | The mapAccumL function behaves like a combination of fmap and foldl; it applies a function to each element of a structure, passing an accumulating parameter from left to right, and returning a final value of this accumulator together with the new structure.
  mapAccumL :: Traversable t => (s -> a -> (s, b)) -> s -> t a -> (s, t b)

  -- | The mapAccumM function behaves like a combination of mapM and mapAccumL that traverses the structure while evaluating the actions and passing an accumulating parameter from left to right. It returns a final value of this accumulator together with the new structure. The accumulator is often used for caching the intermediate results of a computation.
  mapAccumM :: (Monad m, Traversable t) => (s -> a -> m (s, b)) -> s -> t a -> m (s, t b)

  -- | The mapAccumR function behaves like a combination of fmap and foldr; it applies a function to each element of a structure, passing an accumulating parameter from right to left, and returning a final value of this accumulator together with the new structure.
  mapAccumR :: Traversable t => (s -> a -> (s, b)) -> s -> t a -> (s, t b)

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and collect the results. For a version that ignores the results see mapM_.
  mapM :: Monad m => (a -> m b) -> t a -> m (t b)

  -- | Evaluate each monadic action in the structure from left to right, and collect the results. For a version that ignores the results see sequence_.
  sequence :: Monad m => t (m a) -> m (t a)

  -- | Evaluate each action in the structure from left to right, and collect the results. For a version that ignores the results see sequenceA_.
  sequenceA :: Applicative f => t (f a) -> f (t a)

  -- | Map each element of a structure to an action, evaluate these actions from left to right, and collect the results. For a version that ignores the results see traverse_.
  traverse :: Applicative f => (a -> f b) -> t a -> f (t b)
