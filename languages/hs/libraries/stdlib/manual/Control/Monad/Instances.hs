-- | Import `Control.Monad.Instances` to use the exported functions from `base`.
module Control.Monad.Instances where

  -- | fmap is used to apply a function of type (a -> b) to a value of type f a, where f is a functor, to produce a value of type f b. Note that for any type constructor with more than one parameter (e.g., Either), only the last type parameter can be modified with fmap (e.g., b in Either a b).
  fmap :: (a -> b) -> f a -> f b

  -- | Inject a value into the monadic type. This function should not be different from its default implementation as pure. The justification for the existence of this function is merely historic.
  return :: a -> m a
