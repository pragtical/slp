-- | Import `Type.Reflection` to use the exported functions from `base`.
module Type.Reflection where

  -- | A type application.
  App :: forall k2 t k1 a b. () => t ~ a b => TypeRep a -> TypeRep b -> TypeRep t

  -- | Pattern match on a type constructor
  Con :: () => NotApplication a => TyCon -> TypeRep a

  -- | Pattern match on a type constructor including its instantiated kind variables.
  Con' :: () => NotApplication a => TyCon -> [SomeTypeRep] -> TypeRep a

  -- | Type equality decision
  decTypeRep :: forall k1 k2 (a :: k1) (b :: k2). TypeRep a -> TypeRep b -> Either ((a :~~: b) -> Void) (a :~~: b)

  -- | Type equality
  eqTypeRep :: forall k1 k2 (a :: k1) (b :: k2). TypeRep a -> TypeRep b -> Maybe (a :~~: b)

  -- | The function type constructor.
  Fun :: forall k fun (r1 :: RuntimeRep) (r2 :: RuntimeRep) arg res. () => (k ~ Type, fun ~~ (arg -> res)) => TypeRep arg -> TypeRep res -> TypeRep fun

  -- | Apply `Type.Reflection.moduleName` at type `Module -> String`.
  moduleName :: Module -> String

  -- | Apply `Type.Reflection.modulePackage` at type `Module -> String`.
  modulePackage :: Module -> String

  -- | Helper to fully evaluate TyCon for use as NFData(rnf) implementation
  rnfModule :: Module -> ()

  -- | Helper to fully evaluate SomeTypeRep for use as NFData(rnf) implementation
  rnfSomeTypeRep :: SomeTypeRep -> ()

  -- | Apply `Type.Reflection.rnfTyCon` at type `TyCon -> ()`.
  rnfTyCon :: TyCon -> ()

  -- | Helper to fully evaluate TypeRep for use as NFData(rnf) implementation
  rnfTypeRep :: forall {k} (a :: k). TypeRep a -> ()

  -- | Takes a value of type a and returns a concrete representation of that type.
  someTypeRep :: forall {k} proxy (a :: k). Typeable a => proxy a -> SomeTypeRep

  -- | Observe the type constructor of a quantified type representation.
  someTypeRepTyCon :: SomeTypeRep -> TyCon

  -- | Apply `Type.Reflection.splitApps` at type `forall {k} (a :: k). TypeRep a -> (TyCon, [SomeTypeRep])`.
  splitApps :: forall {k} (a :: k). TypeRep a -> (TyCon, [SomeTypeRep])

  -- | Apply `Type.Reflection.tyConModule` at type `TyCon -> String`.
  tyConModule :: TyCon -> String

  -- | Apply `Type.Reflection.tyConName` at type `TyCon -> String`.
  tyConName :: TyCon -> String

  -- | Apply `Type.Reflection.tyConPackage` at type `TyCon -> String`.
  tyConPackage :: TyCon -> String

  -- | Apply `Type.Reflection.typeOf` at type `Typeable a => a -> TypeRep a`.
  typeOf :: Typeable a => a -> TypeRep a

  -- | A explicitly bidirectional pattern synonym to construct a concrete representation of a type.
  TypeRep :: () => Typeable a => TypeRep a

  -- | Apply `Type.Reflection.typeRep` at type `forall {k} (a :: k). Typeable a => TypeRep a`.
  typeRep :: forall {k} (a :: k). Typeable a => TypeRep a

  -- | Observe the kind of a type.
  typeRepKind :: forall k (a :: k). TypeRep a -> TypeRep k

  -- | Observe the type constructor of a type representation
  typeRepTyCon :: forall {k} (a :: k). TypeRep a -> TyCon

  -- | Use a TypeRep as Typeable evidence.
  withTypeable :: forall k (a :: k) r. TypeRep a -> (Typeable a => r) -> r
