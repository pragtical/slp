-- | Import `Data.Data` to use the exported functions from `base`.
module Data.Data where

  -- | Gets the field labels of a constructor. The list of labels is returned in the same order as they were given in the original constructor declaration.
  constrFields :: Constr -> [String]

  -- | Gets the fixity of a constructor
  constrFixity :: Constr -> Fixity

  -- | Gets the index of a constructor (algebraic datatypes only)
  constrIndex :: Constr -> ConIndex

  -- | Gets the public presentation of constructors
  constrRep :: Constr -> ConstrRep

  -- | Gets the datatype of a constructor
  constrType :: Constr -> DataType

  -- | Mediate types and unary type constructors.
  dataCast1 :: Typeable t => (forall d. Data d => c (t d)) -> Maybe (c a)

  -- | Mediate types and binary type constructors.
  dataCast2 :: Typeable t => (forall d e. (Data d, Data e) => c (t d e)) -> Maybe (c a)

  -- | Gets the constructors of an algebraic datatype
  dataTypeConstrs :: DataType -> [Constr]

  -- | Gets the type constructor including the module
  dataTypeName :: DataType -> String

  -- | The outer type constructor of the type
  dataTypeOf :: a -> DataType

  -- | Gets the public presentation of a datatype
  dataTypeRep :: DataType -> DataRep

  -- | Build a term skeleton
  fromConstr :: Data a => Constr -> a

  -- | Build a term and use a generic function for subterms
  fromConstrB :: Data a => (forall d. Data d => d) -> Constr -> a

  -- | Monadic variation on fromConstrB
  fromConstrM :: (Monad m, Data a) => (forall d. Data d => m d) -> Constr -> m a

  -- | Left-associative fold operation for constructor applications.
  gfoldl :: (forall d b. Data d => c (d -> b) -> d -> c b) -> (forall g. g -> c g) -> a -> c a

  -- | A generic monadic transformation that maps over the immediate subterms
  gmapM :: Monad m => (forall d. Data d => d -> m d) -> a -> m a

  -- | Transformation of one immediate subterm with success
  gmapMo :: MonadPlus m => (forall d. Data d => d -> m d) -> a -> m a

  -- | Transformation of at least one immediate subterm does not fail
  gmapMp :: MonadPlus m => (forall d. Data d => d -> m d) -> a -> m a

  -- | A generic query that processes the immediate subterms and returns a list of results. The list is given in the same order as originally specified in the declaration of the data constructors.
  gmapQ :: (forall d. Data d => d -> u) -> a -> [u]

  -- | A generic query that processes one child by index (zero-based)
  gmapQi :: Int -> (forall d. Data d => d -> u) -> a -> u

  -- | A generic query with a left-associative binary operator
  gmapQl :: (r -> r' -> r) -> r -> (forall d. Data d => d -> r') -> a -> r

  -- | A generic query with a right-associative binary operator
  gmapQr :: forall r r'. (r' -> r -> r) -> r -> (forall d. Data d => d -> r') -> a -> r

  -- | A generic transformation that maps over the immediate subterms
  gmapT :: (forall b. Data b => b -> b) -> a -> a

  -- | Unfolding constructor applications
  gunfold :: (forall b r. Data b => c (b -> r) -> c r) -> (forall r. r -> c r) -> Constr -> c a

  -- | Gets the constructor for an index (algebraic datatypes only)
  indexConstr :: DataType -> ConIndex -> Constr

  -- | Test for an algebraic type
  isAlgType :: DataType -> Bool

  -- | Test for a non-representable type
  isNorepType :: DataType -> Bool

  -- | Gets the maximum constructor index of an algebraic datatype
  maxConstrIndex :: DataType -> ConIndex

  -- | Makes a constructor for Char.
  mkCharConstr :: DataType -> Char -> Constr

  -- | Constructs the Char type
  mkCharType :: String -> DataType

  -- | Constructs a constructor
  mkConstr :: DataType -> String -> [String] -> Fixity -> Constr

  -- | Constructs a constructor
  mkConstrTag :: DataType -> String -> Int -> [String] -> Fixity -> Constr

  -- | Constructs an algebraic datatype
  mkDataType :: String -> [Constr] -> DataType

  -- | Constructs the Float type
  mkFloatType :: String -> DataType

  -- | Apply `Data.Data.mkIntegralConstr` at type `(Integral a, Show a) => DataType -> a -> Constr`.
  mkIntegralConstr :: (Integral a, Show a) => DataType -> a -> Constr

  -- | Constructs the Int type
  mkIntType :: String -> DataType

  -- | Constructs a non-representation for a non-representable type
  mkNoRepType :: String -> DataType

  -- | Apply `Data.Data.mkRealConstr` at type `(Real a, Show a) => DataType -> a -> Constr`.
  mkRealConstr :: (Real a, Show a) => DataType -> a -> Constr

  -- | Lookup a constructor via a string
  readConstr :: DataType -> String -> Maybe Constr

  -- | Look up a constructor by its representation
  repConstr :: DataType -> ConstrRep -> Constr

  -- | Gets the string for a constructor
  showConstr :: Constr -> String

  -- | Obtaining the constructor from a given datum. For proper terms, this is meant to be the top-level constructor. Primitive datatypes are here viewed as potentially infinite sets of values (i.e., constructors).
  toConstr :: a -> Constr

  -- | Gets the module of a type constructor: take *.*.*... before name
  tyconModule :: String -> String

  -- | Gets the unqualified type constructor: drop *.*.*... before name
  tyconUQname :: String -> String
