-- | Import `GHC.Generics` to use the exported functions from `base`.
module GHC.Generics where

  -- | The fixity of the constructor
  conFixity :: forall k1 t (f :: k1 -> Type) (a :: k1). t c f a -> Fixity

  -- | Marks if this constructor is a record
  conIsRecord :: forall k1 t (f :: k1 -> Type) (a :: k1). t c f a -> Bool

  -- | The name of the constructor
  conName :: forall k1 t (f :: k1 -> Type) (a :: k1). t c f a -> [Char]

  -- | The name of the datatype (unqualified)
  datatypeName :: forall k1 t (f :: k1 -> Type) (a :: k1). t d f a -> [Char]

  -- | Convert from the datatype to its representation
  from :: a -> Rep a x

  -- | Convert from the datatype to its representation
  from1 :: forall (a :: k). f a -> Rep1 f a

  -- | Defined in Data.Functor.Classes
  Generically1 :: forall {k} (f :: k -> Type) (a :: k). f a -> Generically1 f a Instances Instances details (Generic1 f, Eq1 (Rep1 f)) => Eq1 (Generically1 f)

  -- | Marks if the datatype is actually a newtype
  isNewtype :: forall k1 t (f :: k1 -> Type) (a :: k1). t d f a -> Bool

  -- | The fully-qualified name of the module where the type is declared
  moduleName :: forall k1 t (f :: k1 -> Type) (a :: k1). t d f a -> [Char]

  -- | The package name of the module where the type is declared
  packageName :: forall k1 t (f :: k1 -> Type) (a :: k1). t d f a -> [Char]

  -- | Get the precedence of a fixity value.
  prec :: Fixity -> Int

  -- | The strictness that the compiler inferred for the selector
  selDecidedStrictness :: forall k1 t (f :: k1 -> Type) (a :: k1). t s f a -> DecidedStrictness

  -- | The name of the selector
  selName :: forall k1 t (f :: k1 -> Type) (a :: k1). t s f a -> [Char]

  -- | The selector's strictness annotation (if any)
  selSourceStrictness :: forall k1 t (f :: k1 -> Type) (a :: k1). t s f a ->

  -- | The selector's unpackedness annotation (if any)
  selSourceUnpackedness :: forall k1 t (f :: k1 -> Type) (a :: k1). t s f a ->

  -- | Convert from the representation to the datatype
  to :: Rep a x -> a

  -- | Convert from the representation to the datatype
  to1 :: forall (a :: k). Rep1 f a -> f a

  -- | Apply `GHC.Generics.unComp1` at type `M1 -> f (g p)`.
  unComp1 :: M1 -> f (g p)

  -- | Apply `GHC.Generics.unK1` at type `K1 -> c`.
  unK1 :: K1 -> c

  -- | Apply `GHC.Generics.unM1` at type `M1 -> f p`.
  unM1 :: M1 -> f p

  -- | Apply `GHC.Generics.unPar1` at type `Par1 -> p`.
  unPar1 :: Par1 -> p

  -- | Apply `GHC.Generics.unRec1` at type `Rec1 -> f p`.
  unRec1 :: Rec1 -> f p
