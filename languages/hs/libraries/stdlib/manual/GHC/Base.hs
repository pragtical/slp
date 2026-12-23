-- | Import `GHC.Base` to use the exported functions from `base`.
module GHC.Base where

  -- | Since Void values logically don't exist, this witnesses the logical reasoning tool of "ex falso quodlibet".
  absurd :: Void -> a

  -- | In many situations, the liftM operations can be replaced by uses of ap, which promotes function application.
  ap :: Monad m => m (a -> b) -> m a -> m b

  -- | If the first argument evaluates to True, then the result is the second argument. Otherwise an AssertionFailed exception is raised, containing a String with the source file and line number of the call to assert.
  assert :: Bool -> a -> a

  -- | asTypeOf is a type-restricted version of const. It is usually used as an infix operator, and its typing forces its first argument (which is usually overloaded) to have the same type as the second.
  asTypeOf :: a -> a -> a

  -- | A list producer that can be fused with foldr. This function is merely
  augment :: (forall b. (a -> b -> b) -> b -> b) -> [a] -> [a]

  -- | Apply `GHC.Base.bindIO` at type `IO a -> (a -> IO b) -> IO b`.
  bindIO :: IO a -> (a -> IO b) -> IO b

  -- | Apply `GHC.Base.breakpoint` at type `a -> a`.
  breakpoint :: a -> a

  -- | Apply `GHC.Base.breakpointCond` at type `Bool -> a -> a`.
  breakpointCond :: Bool -> a -> a

  -- | A list producer that can be fused with foldr. This function is merely
  build :: (forall b. (a -> b -> b) -> b -> b) -> [a]

  -- | The function coerce allows you to safely convert between values of types that have the same representation with no run-time overhead. In the simplest case you can use it instead of a newtype constructor, to go from the newtype's concrete type to the abstract type. But it also works in more complicated settings, e.g. converting a list of newtypes to a list of concrete types.
  coerce :: Coercible a b => a -> b

  -- | Apply `GHC.Base.compare` at type `a -> a -> Ordering`.
  compare :: a -> a -> Ordering

  -- | Apply `GHC.Base.compareInt` at type `Int -> Int -> Ordering`.
  compareInt :: Int -> Int -> Ordering

  -- | Apply `GHC.Base.compareWord` at type `Word -> Word -> Ordering`.
  compareWord :: Word -> Word -> Ordering

  -- | const x y always evaluates to x, ignoring its second argument.
  const :: a -> b -> a

  -- | Used to implement div for the Integral typeclass. This performs integer division on its two parameters, truncated towards negative infinity.
  divInt :: Int -> Int -> Int

  -- | Used to implement divMod for the Integral typeclass. This gives a tuple equivalent to
  divModInt :: Int -> Int -> (Int, Int)

  -- | The identity of <|>
  empty :: f a

  -- | Apply `GHC.Base.eqChar` at type `Char -> Char -> Bool`.
  eqChar :: Char -> Char -> Bool

  -- | Apply `GHC.Base.eqDouble` at type `Double -> Double -> Bool`.
  eqDouble :: Double -> Double -> Bool

  -- | Apply `GHC.Base.eqFloat` at type `Float -> Float -> Bool`.
  eqFloat :: Float -> Float -> Bool

  -- | Apply `GHC.Base.eqInt` at type `Int -> Int -> Bool`.
  eqInt :: Int -> Int -> Bool

  -- | This String equality predicate is used when desugaring pattern-matches against strings.
  eqString :: String -> String -> Bool

  -- | Apply `GHC.Base.eqWord` at type `Word -> Word -> Bool`.
  eqWord :: Word -> Word -> Bool

  -- | Apply `GHC.Base.failIO` at type `String -> IO a`.
  failIO :: String -> IO a

  -- | flip f takes its (first) two arguments in the reverse order of f.
  flip :: (a -> b -> c) -> b -> a -> c

  -- | fmap is used to apply a function of type (a -> b) to a value of type f a, where f is a functor, to produce a value of type f b. Note that for any type constructor with more than one parameter (e.g., Either), only the last type parameter can be modified with fmap (e.g., b in Either a b).
  fmap :: (a -> b) -> f a -> f b

  -- | foldr, applied to a binary operator, a starting value (typically the right-identity of the operator), and a list, reduces the list using the binary operator, from right to left:
  foldr :: (a -> b -> b) -> b -> [a] -> b

  -- | Apply `GHC.Base.geInt` at type `Int -> Int -> Bool`.
  geInt :: Int -> Int -> Bool

  -- | Returns the tag of a constructor application; this function was once used by the deriving code for Eq, Ord and Enum.
  getTag :: forall {lev :: Levity} (a :: TYPE ('BoxedRep lev)). DataToTag a => a -> Int#

  -- | Apply `GHC.Base.geWord` at type `Word -> Word -> Bool`.
  geWord :: Word -> Word -> Bool

  -- | Apply `GHC.Base.gtInt` at type `Int -> Int -> Bool`.
  gtInt :: Int -> Int -> Bool

  -- | Apply `GHC.Base.gtWord` at type `Word -> Word -> Bool`.
  gtWord :: Word -> Word -> Bool

  -- | Identity function.
  id :: a -> a

  -- | The call inline f arranges that f is inlined, regardless of its size. More precisely, the call inline f rewrites to the right-hand side of f's definition. This allows the programmer to control inlining from a particular call site rather than the definition site of the function (c.f. INLINE pragmas).
  inline :: a -> a

  -- | Apply `GHC.Base.ip` at type `a`.
  ip :: a

  -- | The join function is the conventional monad join operator. It is used to remove one level of monadic structure, projecting its bound argument into the outer level.
  join :: Monad m => m (m a) -> m a

  -- | The lazy function restrains strictness analysis a little. The call lazy e means the same as e, but lazy has a magical property so far as strictness analysis is concerned: it is lazy in its first argument, even though its semantics is strict. After strictness analysis has run, calls to lazy are inlined to be the identity function.
  lazy :: a -> a

  -- | Apply `GHC.Base.leftSection` at type `forall {n :: Multiplicity} a b. (a %n -> b) -> a %n -> b`.
  leftSection :: forall {n :: Multiplicity} a b. (a %n -> b) -> a %n -> b

  -- | Apply `GHC.Base.leInt` at type `Int -> Int -> Bool`.
  leInt :: Int -> Int -> Bool

  -- | Apply `GHC.Base.leWord` at type `Word -> Word -> Bool`.
  leWord :: Word -> Word -> Bool

  -- | Lift a function to actions. Equivalent to Functor's fmap but implemented using only Applicative's methods: liftA f a = pure f <*> a
  liftA :: Applicative f => (a -> b) -> f a -> f b

  -- | Lift a binary function to actions.
  liftA2 :: (a -> b -> c) -> f a -> f b -> f c

  -- | Lift a ternary function to actions.
  liftA3 :: Applicative f => (a -> b -> c -> d) -> f a -> f b -> f c -> f d

  -- | Promote a function to a monad. This is equivalent to fmap but specialised to Monads.
  liftM :: Monad m => (a1 -> r) -> m a1 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right.
  liftM2 :: Monad m => (a1 -> a2 -> r) -> m a1 -> m a2 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM3 :: Monad m => (a1 -> a2 -> a3 -> r) -> m a1 -> m a2 -> m a3 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM4 :: Monad m => (a1 -> a2 -> a3 -> a4 -> r) -> m a1 -> m a2 -> m a3 -> m a4 -> m r

  -- | Promote a function to a monad, scanning the monadic arguments from left to right (cf. liftM2).
  liftM5 :: Monad m => (a1 -> a2 -> a3 -> a4 -> a5 -> r) -> m a1 -> m a2 -> m a3 -> m a4 -> m a5 -> m r

  -- | Apply `GHC.Base.ltInt` at type `Int -> Int -> Bool`.
  ltInt :: Int -> Int -> Bool

  -- | Apply `GHC.Base.ltWord` at type `Word -> Word -> Bool`.
  ltWord :: Word -> Word -> Bool

  -- | Zero or more.
  many :: f a -> f [a]

  -- | \(\mathcal{O}(n)\). map f xs is the list obtained by applying f to each element of xs, i.e.,
  map :: (a -> b) -> [a] -> [b]

  -- | Apply `GHC.Base.mapFB` at type `(elt -> lst -> lst) -> (a -> elt) -> a -> lst -> lst`.
  mapFB :: (elt -> lst -> lst) -> (a -> elt) -> a -> lst -> lst

  -- | mapM f is equivalent to sequence . map f.
  mapM :: Monad m => (a -> m b) -> [a] -> m [b]

  -- | An associative operation
  mappend :: a -> a -> a

  -- | Apply `GHC.Base.max` at type `a -> a -> a`.
  max :: a -> a -> a

  -- | Apply `GHC.Base.maxInt` at type `Int`.
  maxInt :: Int

  -- | Fold a list using the monoid.
  mconcat :: [a] -> a

  -- | Identity of mappend
  mempty :: a

  -- | Non-lexicographic ordering. This compares the lengths of the byte arrays first and uses a lexicographic ordering if the lengths are equal. Subject to change between major versions.
  min :: a -> a -> a

  -- | Apply `GHC.Base.minInt` at type `Int`.
  minInt :: Int

  -- | Used to implement mod for the Integral typeclass. This performs the modulo operation, satisfying
  modInt :: Int -> Int -> Int

  -- | An associative operation. The default definition is
  mplus :: m a -> m a -> m a

  -- | The identity of mplus. It should also satisfy the equations
  mzero :: m a

  -- | Apply `GHC.Base.neChar` at type `Char -> Char -> Bool`.
  neChar :: Char -> Char -> Bool

  -- | Apply `GHC.Base.neInt` at type `Int -> Int -> Bool`.
  neInt :: Int -> Int -> Bool

  -- | Apply `GHC.Base.neWord` at type `Word -> Word -> Bool`.
  neWord :: Word -> Word -> Bool

  -- | The call noinline f arranges that f will not be inlined. It is removed during CorePrep so that its use imposes no overhead (besides the fact that it blocks inlining.)
  noinline :: a -> a

  -- | Boolean "not"
  not :: Bool -> Bool

  -- | The oneShot function can be used to give a hint to the compiler that its argument will be called at most once, which may (or may not) enable certain optimizations. It can be useful to improve the performance of code in continuation passing style.
  oneShot :: (a -> b) -> a -> b

  -- | The fromEnum method restricted to the type Char.
  ord :: Char -> Int

  -- | otherwise is defined as the value True. It helps to make guards more readable. eg.
  otherwise :: Bool

  -- | Lift a value into the Structure.
  pure :: a -> f a

  -- | Used to implement quot for the Integral typeclass. This performs integer division on its two parameters, truncated towards zero.
  quotInt :: Int -> Int -> Int

  -- | Used to implement quotRem for the Integral typeclass. This gives a tuple equivalent to
  quotRemInt :: Int -> Int -> (Int, Int)

  -- | Used to implement rem for the Integral typeclass. This gives the remainder after integer division of its two parameters, satisfying
  remInt :: Int -> Int -> Int

  -- | Inject a value into the monadic type. This function should not be different from its default implementation as pure. The justification for the existence of this function is merely historic.
  return :: a -> m a

  -- | Apply `GHC.Base.returnIO` at type `a -> IO a`.
  returnIO :: a -> IO a

  -- | Apply `GHC.Base.rightSection` at type `forall {n :: Multiplicity} {o :: Multiplicity} a b c. (a %n -> b %o -> c) -> b %o -> a %n -> c`.
  rightSection :: forall {n :: Multiplicity} {o :: Multiplicity} a b c. (a %n -> b %o -> c) -> b %o -> a %n -> c

  -- | Reduce a non-empty list with <>
  sconcat :: NonEmpty a -> a

  -- | The value of seq a b is bottom if a is bottom, and otherwise equal to b. In other words, it evaluates the first argument a to weak head normal form (WHNF). seq is usually introduced to improve performance by avoiding unneeded laziness.
  seq :: a -> b -> b

  -- | Evaluate each action in the sequence from left to right, and collect the results.
  sequence :: Monad m => [m a] -> m [a]

  -- | This function is used to implement branchless shifts. If the number of bits to shift is greater than or equal to the type size in bits, then the shift must return 0. Instead of doing a test, we use a mask obtained via this function which is branchless too.
  shift_mask :: Int# -> Int# -> Int#

  -- | One or more.
  some :: f a -> f [a]

  -- | Repeat a value n times.
  stimes :: Integral b => b -> a -> a

  -- | Apply `GHC.Base.thenIO` at type `IO a -> IO b -> IO b`.
  thenIO :: IO a -> IO b -> IO b

  -- | Apply `GHC.Base.unIO` at type `IO a -> State# RealWorld -> (# State# RealWorld, a #)`.
  unIO :: IO a -> State# RealWorld -> (# State# RealWorld, a #)

  -- | Apply `GHC.Base.unsafeChr` at type `Int -> Char`.
  unsafeChr :: Int -> Char

  -- | until p f yields the result of applying f until p holds.
  until :: (a -> Bool) -> (a -> a) -> a -> a

  -- | If Void is uninhabited then any Functor that holds only values of type Void is holding no values. It is implemented in terms of fmap absurd.
  vacuous :: Functor f => f Void -> f a

  -- | Conditional execution of Applicative expressions. For example,
  when :: Applicative f => Bool -> f () -> f ()

  -- | Apply `GHC.Base.withDict` at type `forall {rr :: RuntimeRep} (r :: TYPE rr). meth -> (cls => r) -> r`.
  withDict :: forall {rr :: RuntimeRep} (r :: TYPE rr). meth -> (cls => r) -> r
