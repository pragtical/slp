-- | Import `Control.Monad` to use the exported functions from `base`.
module Control.Monad where

  -- | In many situations, the liftM operations can be replaced by uses of ap, which promotes function application.
  ap :: Monad m => m (a -> b) -> m a -> m b

  -- | Defined in GHC.Internal.TH.Syntax
  fail :: HasCallStack => String -> m a

  -- | This generalizes the list-based filter function.
  filterM :: Applicative m => (a -> m Bool) -> [a] -> m [a]

  -- | fmap is used to apply a function of type (a -> b) to a value of type f a, where f is a functor, to produce a value of type f b. Note that for any type constructor with more than one parameter (e.g., Either), only the last type parameter can be modified with fmap (e.g., b in Either a b).
  fmap :: (a -> b) -> f a -> f b

  -- | The foldM function is analogous to foldl, except that its result is encapsulated in a monad. Note that foldM works from left-to-right over the list arguments. This could be an issue where (>>) and the `folded function' are not commutative.
  foldM :: (Foldable t, Monad m) => (b -> a -> m b) -> b -> t a -> m b

  -- | Like foldM, but discards the result.
  foldM_ :: (Foldable t, Monad m) => (b -> a -> m b) -> b -> t a -> m ()

  -- | Repeat an action indefinitely.
  forever :: Applicative f => f a -> f b

  -- | forM is mapM with its arguments flipped. For a version that ignores the results see forM_.
  forM :: (Traversable t, Monad m) => t a -> (a -> m b) -> m (t b)

  -- | forM_ is mapM_ with its arguments flipped. For a version that doesn't ignore the results see forM.
  forM_ :: (Foldable t, Monad m) => t a -> (a -> m b) -> m ()

  -- | Conditional failure of Alternative computations. Defined by
  guard :: Alternative f => Bool -> f ()

  -- | The join function is the conventional monad join operator. It is used to remove one level of monadic structure, projecting its bound argument into the outer level.
  join :: Monad m => m (m a) -> m a

  -- | Promote a function to a monad. This is equivalent to fmap but specialised to Monads.
  liftM :: Monad m => (a1 -> r) -> m a1 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right.
  liftM2 :: Monad m => (a1 -> a2 -> r) -> m a1 -> m a2 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM3 :: Monad m => (a1 -> a2 -> a3 -> r) -> m a1 -> m a2 -> m a3 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM4 :: Monad m => (a1 -> a2 -> a3 -> a4 -> r) -> m a1 -> m a2 -> m a3 -> m a4 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM5 :: Monad m => (a1 -> a2 -> a3 -> a4 -> a5 -> r) -> m a1 -> m a2 -> m a3 -> m a4 -> m a5 -> m r

  -- | The mapAndUnzipM function maps its first argument over a list, returning the result as a pair of lists. This function is mainly used with complicated data structures or a state monad.
  mapAndUnzipM :: Applicative m => (a -> m (b, c)) -> [a] -> m ([b], [c])

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and collect the results. For a version that ignores the results see mapM_.
  mapM :: (Traversable t, Monad m) => (a -> m b) -> t a -> m (t b)

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and ignore the results. For a version that doesn't ignore the results see mapM.
  mapM_ :: (Foldable t, Monad m) => (a -> m b) -> t a -> m ()

  -- | Direct MonadPlus equivalent of filter.
  mfilter :: MonadPlus m => (a -> Bool) -> m a -> m a

  -- | An associative operation. The default definition is
  mplus :: m a -> m a -> m a

  -- | The sum of a collection of actions using (<|>), generalizing concat.
  msum :: (Foldable t, MonadPlus m) => t (m a) -> m a

  -- | The identity of mplus. It should also satisfy the equations
  mzero :: m a

  -- | replicateM n act performs the action act n times, and then returns the list of results.
  replicateM :: Applicative m => Int -> m a -> m [a]

  -- | Like replicateM, but discards the result.
  replicateM_ :: Applicative m => Int -> m a -> m ()

  -- | Inject a value into the monadic type. This function should not be different from its default implementation as pure. The justification for the existence of this function is merely historic.
  return :: a -> m a

  -- | Evaluate each monadic action in the structure from left to right, and collect the results. For a version that ignores the results see sequence_.
  sequence :: (Traversable t, Monad m) => t (m a) -> m (t a)

  -- | Evaluate each monadic action in the structure from left to right, and ignore the results. For a version that doesn't ignore the results see sequence.
  sequence_ :: (Foldable t, Monad m) => t (m a) -> m ()

  -- | The reverse of when.
  unless :: Applicative f => Bool -> f () -> f ()

  -- | void value discards or ignores the result of evaluation, such as the return value of an IO action.
  void :: Functor f => f a -> f ()

  -- | Conditional execution of Applicative expressions. For example,
  when :: Applicative f => Bool -> f () -> f ()

  -- | The zipWithM function generalizes zipWith to arbitrary applicative functors.
  zipWithM :: Applicative m => (a -> b -> m c) -> [a] -> [b] -> m [c]

  -- | zipWithM_ is the extension of zipWithM which ignores the final result.
  zipWithM_ :: Applicative m => (a -> b -> m c) -> [a] -> [b] -> m ()
