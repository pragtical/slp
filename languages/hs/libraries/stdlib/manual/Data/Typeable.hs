-- | Import `Data.Typeable` to use the exported functions from `base`.
module Data.Typeable where

  -- | The type-safe cast operation
  cast :: (Typeable a, Typeable b) => a -> Maybe b

  -- | Decide an equality of two types
  decT :: forall {k} (a :: k) (b :: k). (Typeable a, Typeable b) => Either ((a :~: b) -> Void) (a :~: b)

  -- | Extract a witness of equality of two types
  eqT :: forall {k} (a :: k) (b :: k). (Typeable a, Typeable b) => Maybe (a :~: b)

  -- | Applies a type to a function type. Returns: Just u if the first argument represents a function of type t -> u and the second argument represents a function of type t. Otherwise, returns Nothing.
  funResultTy :: TypeRep -> TypeRep -> Maybe TypeRep

  -- | A flexible variation parameterised in a type constructor
  gcast :: forall {k} (a :: k) (b :: k) c. (Typeable a, Typeable b) => c a -> Maybe (c b)

  -- | Cast over k1 -> k2
  gcast1 :: forall {k1} {k2} c (t :: k2 -> k1) (t' :: k2 -> k1) (a :: k2). (Typeable t, Typeable t') => c (t a) -> Maybe (c (t' a))

  -- | Cast over k1 -> k2 -> k3
  gcast2 :: forall {k1} {k2} {k3} c (t :: k2 -> k3 -> k1) (t' :: k2 -> k3 -> k1) (a :: k2) (b :: k3). (Typeable t, Typeable t') => c (t a b) -> Maybe (c (t' a b))

  -- | Decide heterogeneous equality of two types.
  hdecT :: forall {k1} {k2} (a :: k1) (b :: k2). (Typeable a, Typeable b) => Either ((a :~~: b) -> Void) (a :~~: b)

  -- | Extract a witness of heterogeneous equality of two types
  heqT :: forall {k1} {k2} (a :: k1) (b :: k2). (Typeable a, Typeable b) => Maybe (a :~~: b)

  -- | Build a function type.
  mkFunTy :: TypeRep -> TypeRep -> TypeRep

  -- | Apply `Data.Typeable.rnfTyCon` at type `TyCon -> ()`.
  rnfTyCon :: TyCon -> ()

  -- | Force a TypeRep to normal form.
  rnfTypeRep :: TypeRep -> ()

  -- | Show a type representation
  showsTypeRep :: TypeRep -> ShowS

  -- | Splits a type constructor application. Note that if the type constructor is polymorphic, this will not return the kinds that were used.
  splitTyConApp :: TypeRep -> (TyCon, [TypeRep])

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/Data-Typeable.html
  trLiftedRep :: TypeRep LiftedRep

  -- | Apply `Data.Typeable.tyConFingerprint` at type `TyCon -> Fingerprint`.
  tyConFingerprint :: TyCon -> Fingerprint

  -- | Apply `Data.Typeable.tyConModule` at type `TyCon -> String`.
  tyConModule :: TyCon -> String

  -- | Apply `Data.Typeable.tyConName` at type `TyCon -> String`.
  tyConName :: TyCon -> String

  -- | Apply `Data.Typeable.tyConPackage` at type `TyCon -> String`.
  tyConPackage :: TyCon -> String

  -- | Observe a type representation for the type of a value.
  typeOf :: Typeable a => a -> TypeRep

  -- | Apply `Data.Typeable.typeOf1` at type `Typeable t => t a -> TypeRep`.
  typeOf1 :: Typeable t => t a -> TypeRep

  -- | Apply `Data.Typeable.typeOf2` at type `Typeable t => t a b -> TypeRep`.
  typeOf2 :: Typeable t => t a b -> TypeRep

  -- | Apply `Data.Typeable.typeOf3` at type `Typeable t => t a b c -> TypeRep`.
  typeOf3 :: Typeable t => t a b c -> TypeRep

  -- | Apply `Data.Typeable.typeOf4` at type `Typeable t => t a b c d -> TypeRep`.
  typeOf4 :: Typeable t => t a b c d -> TypeRep

  -- | Apply `Data.Typeable.typeOf5` at type `Typeable t => t a b c d e -> TypeRep`.
  typeOf5 :: Typeable t => t a b c d e -> TypeRep

  -- | Apply `Data.Typeable.typeOf6` at type `Typeable t => t a b c d e f -> TypeRep`.
  typeOf6 :: Typeable t => t a b c d e f -> TypeRep

  -- | Apply `Data.Typeable.typeOf7` at type `Typeable t => t a b c d e f g -> TypeRep`.
  typeOf7 :: Typeable t => t a b c d e f g -> TypeRep

  -- | Takes a value of type a and returns a concrete representation of that type.
  typeRep :: forall {k} proxy (a :: k). Typeable a => proxy a -> TypeRep

  -- | Observe the argument types of a type representation
  typeRepArgs :: TypeRep -> [TypeRep]

  -- | Takes a value of type a and returns a concrete representation of that type.
  typeRepFingerprint :: TypeRep -> Fingerprint

  -- | Observe the type constructor of a quantified type representation.
  typeRepTyCon :: TypeRep -> TyCon
