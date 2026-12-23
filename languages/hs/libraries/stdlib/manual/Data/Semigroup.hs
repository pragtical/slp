-- | Import `Data.Semigroup` to use the exported functions from `base`.
module Data.Semigroup where

  -- | Apply `Data.Semigroup.appEndo` at type `Endo -> a -> a`.
  appEndo :: Endo -> a -> a

  -- | A generalization of cycle to an arbitrary Semigroup. May fail to terminate for some values in some semigroups.
  cycle1 :: Semigroup m => m -> m

  -- | This lets you use a difference list of a Semigroup as a Monoid.
  diff :: Semigroup m => m -> Endo m

  -- | Apply `Data.Semigroup.getAll` at type `All -> Bool`.
  getAll :: All -> Bool

  -- | Apply `Data.Semigroup.getAny` at type `Any -> Bool`.
  getAny :: Any -> Bool

  -- | Apply `Data.Semigroup.getDual` at type `Dual -> a`.
  getDual :: Dual -> a

  -- | Apply `Data.Semigroup.getFirst` at type `First -> a`.
  getFirst :: First -> a

  -- | Apply `Data.Semigroup.getLast` at type `Last -> a`.
  getLast :: Last -> a

  -- | Apply `Data.Semigroup.getMax` at type `Max -> a`.
  getMax :: Max -> a

  -- | Apply `Data.Semigroup.getMin` at type `Min -> a`.
  getMin :: Min -> a

  -- | Apply `Data.Semigroup.getProduct` at type `Product -> a`.
  getProduct :: Product -> a

  -- | Apply `Data.Semigroup.getSum` at type `Sum -> a`.
  getSum :: Sum -> a

  -- | Repeat a value n times.
  mtimesDefault :: (Integral b, Monoid a) => b -> a -> a

  -- | Reduce a non-empty list with <>
  sconcat :: NonEmpty a -> a

  -- | Repeat a value n times.
  stimes :: Integral b => b -> a -> a

  -- | This is a valid definition of stimes for an idempotent Semigroup.
  stimesIdempotent :: Integral b => b -> a -> a

  -- | This is a valid definition of stimes for an idempotent Monoid.
  stimesIdempotentMonoid :: (Integral b, Monoid a) => b -> a -> a

  -- | This is a valid definition of stimes for a Monoid.
  stimesMonoid :: (Integral b, Monoid a) => b -> a -> a

  -- | Apply `Data.Semigroup.unwrapMonoid` at type `WrappedMonoid -> m`.
  unwrapMonoid :: WrappedMonoid -> m
