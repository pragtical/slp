-- | Import `GHC.Exts` to use the exported functions from `base`.
module GHC.Exts where

  -- | A list producer that can be fused with foldr. This function is merely
  augment :: (forall b. (a -> b -> b) -> b -> b) -> [a] -> [a]

  -- | Apply `GHC.Exts.breakpoint` at type `a -> a`.
  breakpoint :: a -> a

  -- | Apply `GHC.Exts.breakpointCond` at type `Bool -> a -> a`.
  breakpointCond :: Bool -> a -> a

  -- | A list producer that can be fused with foldr. This function is merely
  build :: (forall b. (a -> b -> b) -> b -> b) -> [a]

  -- | The function coerce allows you to safely convert between values of types that have the same representation with no run-time overhead. In the simplest case you can use it instead of a newtype constructor, to go from the newtype's concrete type to the abstract type. But it also works in more complicated settings, e.g. converting a list of newtypes to a list of concrete types.
  coerce :: Coercible a b => a -> b

  -- | Semantically, considerAccessible = True. But it has special meaning to the pattern-match checker, which will never flag the clause in which considerAccessible occurs as a guard as redundant or inaccessible. Example:
  considerAccessible :: Bool

  -- | Returns a [String] representing the current call stack. This can be useful for debugging.
  currentCallStack :: IO [String]

  -- | The fromList function constructs the structure l from the given list of Item l
  fromList :: [Item l] -> l

  -- | The fromListN function takes the input list's length and potentially uses it to construct the structure l more efficiently compared to fromList. If the given number does not equal to the input list's length the behaviour of fromListN is not specified.
  fromListN :: Int -> [Item l] -> l

  -- | Since: base-4.9.0.0
  fromString :: String -> a

  -- | Since: base-4.14.0.0
  getDown :: Down -> a

  -- | The groupWith function uses the user supplied function which projects an element out of every list element in order to first sort the input list and then to form groups by equality on these projected elements
  groupWith :: Ord b => (a -> b) -> [a] -> [[a]]

  -- | The call inline f arranges that f is inlined, regardless of its size. More precisely, the call inline f rewrites to the right-hand side of f's definition. This allows the programmer to control inlining from a particular call site rather than the definition site of the function (c.f. INLINE pragmas).
  inline :: a -> a

  -- | Apply `GHC.Exts.KindRepApp` at type `KindRep -> KindRep -> KindRep`.
  KindRepApp :: KindRep -> KindRep -> KindRep

  -- | Apply `GHC.Exts.KindRepFun` at type `KindRep -> KindRep -> KindRep`.
  KindRepFun :: KindRep -> KindRep -> KindRep

  -- | Apply `GHC.Exts.KindRepTyConApp` at type `TyCon -> [KindRep] -> KindRep`.
  KindRepTyConApp :: TyCon -> [KindRep] -> KindRep

  -- | Apply `GHC.Exts.KindRepTYPE` at type `RuntimeRep -> KindRep`.
  KindRepTYPE :: RuntimeRep -> KindRep

  -- | Apply `GHC.Exts.KindRepTypeLitD` at type `TypeLitSort -> [Char] -> KindRep`.
  KindRepTypeLitD :: TypeLitSort -> [Char] -> KindRep

  -- | Apply `GHC.Exts.KindRepTypeLitS` at type `TypeLitSort -> Addr# -> KindRep`.
  KindRepTypeLitS :: TypeLitSort -> Addr# -> KindRep

  -- | Apply `GHC.Exts.KindRepVar` at type `KindBndr -> KindRep`.
  KindRepVar :: KindBndr -> KindRep

  -- | The lazy function restrains strictness analysis a little. The call lazy e means the same as e, but lazy has a magical property so far as strictness analysis is concerned: it is lazy in its first argument, even though its semantics is strict. After strictness analysis has run, calls to lazy are inlined to be the identity function.
  lazy :: a -> a

  -- | Apply `GHC.Exts.leftSection` at type `forall {n :: Multiplicity} a b. (a %n -> b) -> a %n -> b`.
  leftSection :: forall {n :: Multiplicity} a b. (a %n -> b) -> a %n -> b

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Exts.html
  maxTupleSize :: Int

  -- | The call noinline f arranges that f will not be inlined. It is removed during CorePrep so that its use imposes no overhead (besides the fact that it blocks inlining.)
  noinline :: a -> a

  -- | The oneShot function can be used to give a hint to the compiler that its argument will be called at most once, which may (or may not) enable certain optimizations. It can be useful to improve the performance of code in continuation passing style.
  oneShot :: (a -> b) -> a -> b

  -- | Compare the underlying pointers of two values for equality.
  reallyUnsafePtrEquality :: a -> a -> Int#

  -- | Apply `GHC.Exts.rightSection` at type `forall {n :: Multiplicity} {o :: Multiplicity} a b c. (a %n -> b %o -> c) -> b %o -> a %n -> c`.
  rightSection :: forall {n :: Multiplicity} {o :: Multiplicity} a b c. (a %n -> b %o -> c) -> b %o -> a %n -> c

  -- | The value of seq a b is bottom if a is bottom, and otherwise equal to b. In other words, it evaluates the first argument a to weak head normal form (WHNF). seq is usually introduced to improve performance by avoiding unneeded laziness.
  seq :: a -> b -> b

  -- | The sortWith function sorts a list of elements using the user supplied function to project something out of each element
  sortWith :: Ord b => (a -> b) -> [a] -> [a]

  -- | the ensures that all the elements of the list are identical and then returns that unique element
  the :: Eq a => [a] -> a

  -- | The toList function extracts a list of Item l from the structure l. It should satisfy fromList . toList = id.
  toList :: l -> [Item l]

  -- | Deprecated: Use traceEvent or traceEventIO
  traceEvent :: String -> IO ()

  -- | Apply `GHC.Exts.TrNameD` at type `[Char] -> TrName`.
  TrNameD :: [Char] -> TrName

  -- | Apply `GHC.Exts.TrNameS` at type `Addr# -> TrName`.
  TrNameS :: Addr# -> TrName

  -- | Apply `GHC.Exts.TypeLitChar` at type `TypeLitSort`.
  TypeLitChar :: TypeLitSort

  -- | Apply `GHC.Exts.TypeLitNat` at type `TypeLitSort`.
  TypeLitNat :: TypeLitSort

  -- | Apply `GHC.Exts.TypeLitSymbol` at type `TypeLitSort`.
  TypeLitSymbol :: TypeLitSort

  -- | Apply `GHC.Exts.withDict` at type `forall {rr :: RuntimeRep} (r :: TYPE rr). meth -> (cls => r) -> r`.
  withDict :: forall {rr :: RuntimeRep} (r :: TYPE rr). meth -> (cls => r) -> r
