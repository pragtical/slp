-- | Import `Data.Monoid` to use the exported functions from `base`.
module Data.Monoid where

  -- | Apply `Data.Monoid.appEndo` at type `Endo -> a -> a`.
  appEndo :: Endo -> a -> a

  -- | Apply `Data.Monoid.getAll` at type `All -> Bool`.
  getAll :: All -> Bool

  -- | Apply `Data.Monoid.getAlt` at type `Alt -> f a`.
  getAlt :: Alt -> f a

  -- | Apply `Data.Monoid.getAny` at type `Any -> Bool`.
  getAny :: Any -> Bool

  -- | Apply `Data.Monoid.getAp` at type `Ap -> f a`.
  getAp :: Ap -> f a

  -- | Apply `Data.Monoid.getDual` at type `Dual -> a`.
  getDual :: Dual -> a

  -- | Apply `Data.Monoid.getFirst` at type `First -> Maybe a`.
  getFirst :: First -> Maybe a

  -- | Apply `Data.Monoid.getLast` at type `Last -> Maybe a`.
  getLast :: Last -> Maybe a

  -- | Apply `Data.Monoid.getProduct` at type `Product -> a`.
  getProduct :: Product -> a

  -- | Apply `Data.Monoid.getSum` at type `Sum -> a`.
  getSum :: Sum -> a

  -- | An associative operation
  mappend :: a -> a -> a

  -- | Fold a list using the monoid.
  mconcat :: [a] -> a

  -- | Identity of mappend
  mempty :: a
