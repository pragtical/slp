-- | Import `Type.Reflection.Unsafe` to use the exported functions from `base`.
module Type.Reflection.Unsafe where

  -- | Construct a representation for a type application.
  mkTrApp :: forall k1 k2 (a :: k1 -> k2) (b :: k1). TypeRep a -> TypeRep b -> TypeRep (a b)

  -- | Construct a representation for a type constructor applied at a monomorphic kind.
  mkTrCon :: forall k (a :: k). TyCon -> [SomeTypeRep] -> TypeRep a

  -- | Exquisitely unsafe.
  mkTyCon :: String -> String -> String -> Int -> KindRep -> TyCon

  -- | Apply `Type.Reflection.Unsafe.someTypeRepFingerprint` at type `SomeTypeRep -> Fingerprint`.
  someTypeRepFingerprint :: SomeTypeRep -> Fingerprint

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Type-Reflection-Unsafe.html
  tyConFingerprint :: TyCon -> Fingerprint

  -- | Apply `Type.Reflection.Unsafe.tyConKindArgs` at type `TyCon -> Int`.
  tyConKindArgs :: TyCon -> Int

  -- | Apply `Type.Reflection.Unsafe.tyConKindRep` at type `TyCon -> KindRep`.
  tyConKindRep :: TyCon -> KindRep

  -- | Observe the Fingerprint of a type representation
  typeRepFingerprint :: forall {k} (a :: k). TypeRep a -> Fingerprint
