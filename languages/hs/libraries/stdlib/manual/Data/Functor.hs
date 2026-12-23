-- | Import `Data.Functor` to use the exported functions from `base`.
module Data.Functor where

  -- | fmap is used to apply a function of type (a -> b) to a value of type f a, where f is a functor, to produce a value of type f b. Note that for any type constructor with more than one parameter (e.g., Either), only the last type parameter can be modified with fmap (e.g., b in Either a b).
  fmap :: (a -> b) -> f a -> f b

  -- | Generalization of Data.List.unzip.
  unzip :: Functor f => f (a, b) -> (f a, f b)

  -- | void value discards or ignores the result of evaluation, such as the return value of an IO action.
  void :: Functor f => f a -> f ()
