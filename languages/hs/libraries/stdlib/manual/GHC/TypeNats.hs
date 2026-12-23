-- | Import `GHC.TypeNats` to use the exported functions from `base`.
module GHC.TypeNats where

  -- | Like sameNat, but if the numbers aren't equal, this additionally provides proof of LT or GT.
  cmpNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> OrderingI a b

  -- | We either get evidence that this function was instantiated with the same type-level numbers, or that the type-level numbers are distinct.
  decideNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> Either ((a :~: b) -> Void) (a :~: b)

  -- | Return the Natural number corresponding to n in an SNat n value.
  fromSNat :: forall (n :: Nat). SNat n -> Natural

  -- | Apply `GHC.TypeNats.natSing` at type `SNat n`.
  natSing :: SNat n

  -- | Since: base-4.10.0.0
  natVal :: forall (n :: Nat) proxy. KnownNat n => proxy n -> Natural

  -- | Since: base-4.10.0.0
  natVal' :: forall (n :: Nat). KnownNat n => Proxy# n -> Natural

  -- | We either get evidence that this function was instantiated with the same type-level numbers, or Nothing.
  sameNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> Maybe (a :~: b)

  -- | A explicitly bidirectional pattern synonym relating an SNat to a KnownNat constraint.
  SNat :: () => KnownNat n => SNat n

  -- | Convert an integer into an unknown type-level natural.
  someNatVal :: Natural -> SomeNat

  -- | Convert an explicit SNat n value into an implicit KnownNat n constraint.
  withKnownNat :: forall (n :: Nat) r. SNat n -> (KnownNat n => r) -> r

  -- | Convert a Natural number into an SNat n value, where n is a fresh type-level natural number.
  withSomeSNat :: Natural -> (forall (n :: Nat). SNat n -> r) -> r
