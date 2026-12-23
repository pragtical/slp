-- | Import `Control.Applicative` to use the exported functions from `base`.
module Control.Applicative where

  -- | The sum of a collection of actions using (<|>), generalizing concat.
  asum :: (Foldable t, Alternative f) => t (f a) -> f a

  -- | The identity of <|>
  empty :: f a

  -- | Apply `Control.Applicative.getConst` at type `Const -> a`.
  getConst :: Const -> a

  -- | Apply `Control.Applicative.getZipList` at type `ZipList -> [a]`.
  getZipList :: ZipList -> [a]

  -- | Lift a function to actions. Equivalent to Functor's fmap but implemented using only Applicative's methods: liftA f a = pure f <*> a
  liftA :: Applicative f => (a -> b) -> f a -> f b

  -- | Lift a binary function to actions.
  liftA2 :: (a -> b -> c) -> f a -> f b -> f c

  -- | Lift a ternary function to actions.
  liftA3 :: Applicative f => (a -> b -> c -> d) -> f a -> f b -> f c -> f d

  -- | Zero or more.
  many :: f a -> f [a]

  -- | One or none.
  optional :: Alternative f => f a -> f (Maybe a)

  -- | Lift a value into the Structure.
  pure :: a -> f a

  -- | One or more.
  some :: f a -> f [a]

  -- | Apply `Control.Applicative.unwrapArrow` at type `WrappedArrow -> a b c`.
  unwrapArrow :: WrappedArrow -> a b c

  -- | Apply `Control.Applicative.unwrapMonad` at type `WrappedMonad -> m a`.
  unwrapMonad :: WrappedMonad -> m a
