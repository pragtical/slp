-- | Import `Data.Type.Equality` to use the exported functions from `base`.
module Data.Type.Equality where

  -- | Apply one equality to another, respectively
  apply :: forall {k1} {k2} (f :: k1 -> k2) (g :: k1 -> k2) (a :: k1) (b :: k1). (f :~: g) -> (a :~: b) -> f a :~: g b

  -- | Type-safe cast, using propositional equality
  castWith :: (a :~: b) -> a -> b

  -- | Generalized form of type-safe cast using propositional equality
  gcastWith :: forall {k} (a :: k) (b :: k) r. (a :~: b) -> (a ~ b => r) -> r

  -- | Extract equality of the arguments from an equality of applied types
  inner :: forall {k1} {k2} (f :: k1 -> k2) (a :: k1) (g :: k1 -> k2) (b :: k1). (f a :~: g b) -> a :~: b

  -- | Extract equality of type constructors from an equality of applied types
  outer :: forall {k1} {k2} (f :: k1 -> k2) (a :: k1) (g :: k1 -> k2) (b :: k1). (f a :~: g b) -> f :~: g

  -- | Symmetry of equality
  sym :: forall {k} (a :: k) (b :: k). (a :~: b) -> b :~: a

  -- | Conditionally prove the equality of a and b.
  testEquality :: forall (a :: k) (b :: k). f a -> f b -> Maybe (a :~: b)

  -- | Transitivity of equality
  trans :: forall {k} (a :: k) (b :: k) (c :: k). (a :~: b) -> (b :~: c) -> a :~: c
