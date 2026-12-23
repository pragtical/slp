-- | Import `GHC.TypeLits` to use the exported functions from `base`.
module GHC.TypeLits where

  -- | Apply `GHC.TypeLits.charSing` at type `SChar n`.
  charSing :: SChar n

  -- | Apply `GHC.TypeLits.charVal` at type `forall (n :: Char) proxy. KnownChar n => proxy n -> Char`.
  charVal :: forall (n :: Char) proxy. KnownChar n => proxy n -> Char

  -- | Apply `GHC.TypeLits.charVal'` at type `forall (n :: Char). KnownChar n => Proxy# n -> Char`.
  charVal' :: forall (n :: Char). KnownChar n => Proxy# n -> Char

  -- | Like sameChar, but if the Chars aren't equal, this additionally provides proof of LT or GT.
  cmpChar :: forall (a :: Char) (b :: Char) proxy1 proxy2. (KnownChar a, KnownChar b) => proxy1 a -> proxy2 b -> OrderingI a b

  -- | Like sameNat, but if the numbers aren't equal, this additionally provides proof of LT or GT.
  cmpNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> OrderingI a b

  -- | Like sameSymbol, but if the symbols aren't equal, this additionally provides proof of LT or GT.
  cmpSymbol :: forall (a :: Symbol) (b :: Symbol) proxy1 proxy2. (KnownSymbol a, KnownSymbol b) => proxy1 a -> proxy2 b -> OrderingI a b

  -- | We either get evidence that this function was instantiated with the same type-level characters, or that the type-level characters are distinct.
  decideChar :: forall (a :: Char) (b :: Char) proxy1 proxy2. (KnownChar a, KnownChar b) => proxy1 a -> proxy2 b -> Either ((a :~: b) -> Void) (a :~: b)

  -- | We either get evidence that this function was instantiated with the same type-level numbers, or that the type-level numbers are distinct.
  decideNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> Either ((a :~: b) -> Void) (a :~: b)

  -- | We either get evidence that this function was instantiated with the same type-level symbols, or that the type-level symbols are distinct.
  decideSymbol :: forall (a :: Symbol) (b :: Symbol) proxy1 proxy2. (KnownSymbol a, KnownSymbol b) => proxy1 a -> proxy2 b -> Either ((a :~: b) -> Void) (a :~: b)

  -- | Return the Char corresponding to c in an SChar c value.
  fromSChar :: forall (c :: Char). SChar c -> Char

  -- | Return the Integer corresponding to n in an SNat n value. The returned Integer is always non-negative.
  fromSNat :: forall (n :: Nat). SNat n -> Integer

  -- | Return the String corresponding to s in an SSymbol s value.
  fromSSymbol :: forall (s :: Symbol). SSymbol s -> String

  -- | Apply `GHC.TypeLits.natSing` at type `SNat n`.
  natSing :: SNat n

  -- | Since: base-4.7.0.0
  natVal :: forall (n :: Nat) proxy. KnownNat n => proxy n -> Integer

  -- | Since: base-4.8.0.0
  natVal' :: forall (n :: Nat). KnownNat n => Proxy# n -> Integer

  -- | We either get evidence that this function was instantiated with the same type-level characters, or Nothing.
  sameChar :: forall (a :: Char) (b :: Char) proxy1 proxy2. (KnownChar a, KnownChar b) => proxy1 a -> proxy2 b -> Maybe (a :~: b)

  -- | We either get evidence that this function was instantiated with the same type-level numbers, or Nothing.
  sameNat :: forall (a :: Nat) (b :: Nat) proxy1 proxy2. (KnownNat a, KnownNat b) => proxy1 a -> proxy2 b -> Maybe (a :~: b)

  -- | We either get evidence that this function was instantiated with the same type-level symbols, or Nothing.
  sameSymbol :: forall (a :: Symbol) (b :: Symbol) proxy1 proxy2. (KnownSymbol a, KnownSymbol b) => proxy1 a -> proxy2 b -> Maybe (a :~: b)

  -- | A explicitly bidirectional pattern synonym relating an SChar to a KnownChar constraint.
  SChar :: () => KnownChar c => SChar c

  -- | A explicitly bidirectional pattern synonym relating an SNat to a KnownNat constraint.
  SNat :: () => KnownNat n => SNat n

  -- | Convert a character into an unknown type-level char.
  someCharVal :: Char -> SomeChar

  -- | Convert an integer into an unknown type-level natural.
  someNatVal :: Integer -> Maybe SomeNat

  -- | Convert a string into an unknown type-level symbol.
  someSymbolVal :: String -> SomeSymbol

  -- | A explicitly bidirectional pattern synonym relating an SSymbol to a KnownSymbol constraint.
  SSymbol :: () => KnownSymbol s => SSymbol s

  -- | Apply `GHC.TypeLits.symbolSing` at type `SSymbol n`.
  symbolSing :: SSymbol n

  -- | Since: base-4.7.0.0
  symbolVal :: forall (n :: Symbol) proxy. KnownSymbol n => proxy n -> String

  -- | Since: base-4.8.0.0
  symbolVal' :: forall (n :: Symbol). KnownSymbol n => Proxy# n -> String

  -- | Convert an explicit SChar c value into an implicit KnownChar c constraint.
  withKnownChar :: forall (c :: Char) r. SChar c -> (KnownChar c => r) -> r

  -- | Convert an explicit SNat n value into an implicit KnownNat n constraint.
  withKnownNat :: forall (n :: Nat) r. SNat n -> (KnownNat n => r) -> r

  -- | Convert an explicit SSymbol s value into an implicit KnownSymbol s constraint.
  withKnownSymbol :: forall (s :: Symbol) r. SSymbol s -> (KnownSymbol s => r) -> r

  -- | Convert a Char into an SChar c value, where c is a fresh type-level character.
  withSomeSChar :: Char -> (forall (c :: Char). SChar c -> r) -> r

  -- | Attempt to convert an Integer into an SNat n value, where n is a fresh type-level natural number. If the Integer argument is non-negative, invoke the continuation with Just sn, where sn is the SNat n value. If the Integer argument is negative, invoke the continuation with Nothing.
  withSomeSNat :: Integer -> (forall (n :: Nat). Maybe (SNat n) -> r) -> r

  -- | Convert a String into an SSymbol s value, where s is a fresh type-level symbol.
  withSomeSSymbol :: String -> (forall (s :: Symbol). SSymbol s -> r) -> r
