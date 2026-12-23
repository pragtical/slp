-- | Import `Data.Type.Coercion` to use the exported functions from `base`.
module Data.Type.Coercion where

  -- | Type-safe cast, using representational equality
  coerceWith :: Coercion a b -> a -> b

  -- | Generalized form of type-safe cast using representational equality
  gcoerceWith :: forall {k} (a :: k) (b :: k) r. Coercion a b -> (Coercible a b => r) -> r

  -- | Convert propositional (nominal) equality to representational equality
  repr :: forall {k} (a :: k) (b :: k). (a :~: b) -> Coercion a b

  -- | Symmetry of representational equality
  sym :: forall {k} (a :: k) (b :: k). Coercion a b -> Coercion b a

  -- | Conditionally prove the representational equality of a and b.
  testCoercion :: forall (a :: k) (b :: k). f a -> f b -> Maybe (Coercion a b)

  -- | Transitivity of representational equality
  trans :: forall {k} (a :: k) (b :: k) (c :: k). Coercion a b -> Coercion b c -> Coercion a c
