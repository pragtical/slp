-- | Import `Unsafe.Coerce` to use the exported functions from `base`.
module Unsafe.Coerce where

  -- | unsafeCoerce coerces a value from one type to another, bypassing the type-checker.
  unsafeCoerce :: a -> b

  -- | Apply `Unsafe.Coerce.unsafeCoerceAddr` at type `forall (a :: TYPE 'AddrRep) (b :: TYPE 'AddrRep). a -> b`.
  unsafeCoerceAddr :: forall (a :: TYPE 'AddrRep) (b :: TYPE 'AddrRep). a -> b

  -- | Apply `Unsafe.Coerce.unsafeCoerceUnlifted` at type `forall (a :: UnliftedType) (b :: UnliftedType). a -> b`.
  unsafeCoerceUnlifted :: forall (a :: UnliftedType) (b :: UnliftedType). a -> b

  -- | Apply `Unsafe.Coerce.unsafeEqualityProof` at type `forall {k} (a :: k) (b :: k). UnsafeEquality a b`.
  unsafeEqualityProof :: forall {k} (a :: k) (b :: k). UnsafeEquality a b
