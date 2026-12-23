-- | Import `Data.Functor.Contravariant` to use the exported functions from `base`.
module Data.Functor.Contravariant where

  -- | Apply `Data.Functor.Contravariant.comparisonEquivalence` at type `Comparison a -> Equivalence a`.
  comparisonEquivalence :: Comparison a -> Equivalence a

  -- | Apply `Data.Functor.Contravariant.contramap` at type `(a' -> a) -> f a -> f a'`.
  contramap :: (a' -> a) -> f a -> f a'

  -- | Compare using compare.
  defaultComparison :: Ord a => Comparison a

  -- | Check for equivalence with ==.
  defaultEquivalence :: Eq a => Equivalence a

  -- | Apply `Data.Functor.Contravariant.getComparison` at type `Comparison -> a -> a -> Ordering`.
  getComparison :: Comparison -> a -> a -> Ordering

  -- | Apply `Data.Functor.Contravariant.getEquivalence` at type `Equivalence -> a -> a -> Bool`.
  getEquivalence :: Equivalence -> a -> a -> Bool

  -- | Apply `Data.Functor.Contravariant.getOp` at type `Op -> b -> a`.
  getOp :: Op -> b -> a

  -- | Apply `Data.Functor.Contravariant.getPredicate` at type `Predicate -> a -> Bool`.
  getPredicate :: Predicate -> a -> Bool

  -- | If f is both Functor and Contravariant then by the time you factor in the laws of each of those classes, it can't actually use its argument in any meaningful capacity.
  phantom :: (Functor f, Contravariant f) => f a -> f b
