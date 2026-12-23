-- | Import `Prelude` to use the exported functions from `base`.
module Prelude where

  -- | Absolute value.
  abs :: a -> a

  -- | Apply `Prelude.acos` at type `a -> a`.
  acos :: a -> a

  -- | Apply `Prelude.acosh` at type `a -> a`.
  acosh :: a -> a

  -- | Determines whether all elements of the structure satisfy the predicate.
  all :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | and returns the conjunction of a container of Bools. For the result to be True, the container must be finite; False, however, results from a False value finitely far from the left end.
  and :: Foldable t => t Bool -> Bool

  -- | Determines whether any element of the structure satisfies the predicate.
  any :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | The computation appendFile file str function appends the string str, to the file file.
  appendFile :: FilePath -> String -> IO ()

  -- | Apply `Prelude.asin` at type `a -> a`.
  asin :: a -> a

  -- | Apply `Prelude.asinh` at type `a -> a`.
  asinh :: a -> a

  -- | asTypeOf is a type-restricted version of const. It is usually used as an infix operator, and its typing forces its first argument (which is usually overloaded) to have the same type as the second.
  asTypeOf :: a -> a -> a

  -- | Apply `Prelude.atan` at type `a -> a`.
  atan :: a -> a

  -- | a version of arctangent taking two real floating-point arguments. For real floating x and y, atan2 y x computes the angle (from the positive x-axis) of the vector from the origin to the point (x,y). atan2 y x returns a value in the range [-pi, pi]. It follows the Common Lisp semantics for the origin when signed zeroes are supported. atan2 y 1, with y in a type that is RealFloat, should return the same value as atan y. A default definition of atan2 is provided, but implementors can provide a more accurate implementation.
  atan2 :: a -> a -> a

  -- | Defined in GHC.Internal.Foreign.C.Types
  atanh :: a -> a

  -- | break, applied to a predicate p and a list xs, returns a tuple where first element is longest prefix (possibly empty) of xs of elements that do not satisfy p and second element is the remainder of the list:
  break :: (a -> Bool) -> [a] -> ([a], [a])

  -- | ceiling x returns the least integer not less than x
  ceiling :: Integral b => a -> b

  -- | Apply `Prelude.compare` at type `a -> a -> Ordering`.
  compare :: a -> a -> Ordering

  -- | The concatenation of all the elements of a container of lists.
  concat :: Foldable t => t [a] -> [a]

  -- | Map a function over all the elements of a container and concatenate the resulting lists.
  concatMap :: Foldable t => (a -> [b]) -> t a -> [b]

  -- | const x y always evaluates to x, ignoring its second argument.
  const :: a -> b -> a

  -- | Apply `Prelude.cos` at type `a -> a`.
  cos :: a -> a

  -- | Apply `Prelude.cosh` at type `a -> a`.
  cosh :: a -> a

  -- | Convert an uncurried function to a curried function.
  curry :: ((a, b) -> c) -> a -> b -> c

  -- | cycle ties a finite list into a circular one, or equivalently, the infinite repetition of the original list. It is the identity on infinite lists.
  cycle :: HasCallStack => [a] -> [a]

  -- | The function decodeFloat applied to a real floating-point number returns the significand expressed as an Integer and an appropriately scaled exponent (an Int). 
  decodeFloat :: a -> (Integer, Int)

  -- | Integer division truncated toward negative infinity.
  div :: a -> a -> a

  -- | simultaneous div and mod.
  divMod :: a -> a -> (a, a)

  -- | drop n xs returns the suffix of xs after the first n elements, or [] if n >= length xs.
  drop :: Int -> [a] -> [a]

  -- | dropWhile p xs returns the suffix remaining after takeWhile p xs.
  dropWhile :: (a -> Bool) -> [a] -> [a]

  -- | Case analysis for the Either type. If the value is Left a, apply the first function to a; if it is Right b, apply the second function to b.
  either :: (a -> c) -> (b -> c) -> Either a b -> c

  -- | Does the element occur in the structure?
  elem :: Eq a => a -> t a -> Bool

  -- | encodeFloat performs the inverse of decodeFloat in the sense that for finite x with the exception of -0.0, uncurry encodeFloat (decodeFloat x) = x. encodeFloat m n is one of the two closest representable floating-point numbers to m*b^^n (or ±Infinity if overflow occurs); usually the closer, but if m contains too many bits, the result may be rounded in the wrong direction.
  encodeFloat :: Integer -> Int -> a

  -- | Used in Haskell's translation of [n..] with [n..] = enumFrom n, a possible implementation being enumFrom n = n : enumFrom (succ n).
  enumFrom :: a -> [a]

  -- | Used in Haskell's translation of [n,n'..] with [n,n'..] = enumFromThen n n', a possible implementation being enumFromThen n n' = n : n' : worker (f x) (f x n'), worker s v = v : worker s (s v), x = fromEnum n' - fromEnum n and
  enumFromThen :: a -> a -> [a]

  -- | Used in Haskell's translation of [n,n'..m] with [n,n'..m] = enumFromThenTo n n' m, a possible implementation being enumFromThenTo n n' m = worker (f x) (c x) n m, x = fromEnum n' - fromEnum n, c x = bool (>=) ((x 0)
  enumFromThenTo :: a -> a -> a -> [a]

  -- | Used in Haskell's translation of [n..m] with [n..m] = enumFromTo n m, a possible implementation being
  enumFromTo :: a -> a -> [a]

  -- | error stops execution and displays an error message.
  error :: HasCallStack => [Char] -> a

  -- | A variant of error that does not produce a stack trace.
  errorWithoutStackTrace :: [Char] -> a

  -- | Apply `Prelude.even` at type `Integral a => a -> Bool`.
  even :: Integral a => a -> Bool

  -- | Apply `Prelude.exp` at type `a -> a`.
  exp :: a -> a

  -- | exponent corresponds to the second component of decodeFloat. exponent 0 = 0 and for finite nonzero x, exponent x = snd (decodeFloat x) + floatDigits x. If x is a finite floating-point number, it is equal in value to significand x * b ^^ exponent x, where b is the floating-point radix. The behaviour is unspecified on infinite or NaN values.
  exponent :: a -> Int

  -- | Defined in GHC.Internal.TH.Syntax
  fail :: HasCallStack => String -> m a

  -- | \(\mathcal{O}(n)\). filter, applied to a predicate and a list, returns the list of those elements that satisfy the predicate; i.e.,
  filter :: (a -> Bool) -> [a] -> [a]

  -- | flip f takes its (first) two arguments in the reverse order of f.
  flip :: (a -> b -> c) -> b -> a -> c

  -- | a constant function, returning the number of digits of floatRadix in the significand
  floatDigits :: a -> Int

  -- | a constant function, returning the radix of the representation (often 2)
  floatRadix :: a -> Integer

  -- | A constant function, returning the lowest and highest values that exponent x may assume for a normal x. The relation to IEEE emin and emax is floatRange x = (emin + 1, emax + 1).
  floatRange :: a -> (Int, Int)

  -- | floor x returns the greatest integer not greater than x
  floor :: Integral b => a -> b

  -- | fmap is used to apply a function of type (a -> b) to a value of type f a, where f is a functor, to produce a value of type f b. Note that for any type constructor with more than one parameter (e.g., Either), only the last type parameter can be modified with fmap (e.g., b in Either a b).
  fmap :: (a -> b) -> f a -> f b

  -- | Left-associative fold of a structure, lazy in the accumulator. This is rarely what you want, but can work well for structures with efficient right-to-left sequencing and an operator that is lazy in its left argument.
  foldl :: (b -> a -> b) -> b -> t a -> b

  -- | Left-associative fold of a structure but with strict application of the operator.
  foldl' :: (b -> a -> b) -> b -> t a -> b

  -- | A variant of foldl that has no base case, and thus may only be applied to non-empty structures.
  foldl1 :: (a -> a -> a) -> t a -> a

  -- | Map each element of the structure into a monoid, and combine the results with (<>). This fold is right-associative and lazy in the accumulator. For strict left-associative folds consider foldMap' instead.
  foldMap :: Monoid m => (a -> m) -> t a -> m

  -- | Right-associative fold of a structure, lazy in the accumulator.
  foldr :: (a -> b -> b) -> b -> t a -> b

  -- | A variant of foldr that has no base case, and thus may only be applied to non-empty structures.
  foldr1 :: (a -> a -> a) -> t a -> a

  -- | Convert to an Int. It is implementation-dependent what fromEnum returns when applied to a value that is too large to fit in an Int.
  fromEnum :: a -> Int

  -- | Conversion from an Integer. An integer literal represents the application of the function fromInteger to the appropriate value of type Integer, so such literals have type (Num a) => a.
  fromInteger :: Integer -> a

  -- | General coercion from Integral types.
  fromIntegral :: (Integral a, Num b) => a -> b

  -- | Conversion from a Rational (that is Ratio Integer). A floating literal stands for an application of fromRational to a value of type Rational, so such literals have type (Fractional a) => a.
  fromRational :: Rational -> a

  -- | Extract the first component of a pair.
  fst :: (a, b) -> a

  -- | gcd x y is the non-negative factor of both x and y of which every common factor of x and y is also a factor; for example gcd 4 2 = 2, gcd (-4) 6 = 2, gcd 0 4 = 4. gcd 0 0 = 0. (That is, the common divisor that is "greatest" in the divisibility preordering.)
  gcd :: Integral a => a -> a -> a

  -- | Read a single character from the standard input device.
  getChar :: IO Char

  -- | The getContents operation returns all user input as a single string, which is read lazily as it is needed.
  getContents :: IO String

  -- | Read a line from the standard input device.
  getLine :: IO String

  -- | Warning: This is a partial function, it throws an error on empty lists. Use pattern matching, uncons or listToMaybe instead. Consider refactoring to use Data.List.NonEmpty.
  head :: HasCallStack => [a] -> a

  -- | Identity function.
  id :: a -> a

  -- | \(\mathcal{O}(n)\). Return all the elements of a list except the last one. The list must be non-empty.
  init :: HasCallStack => [a] -> [a]

  -- | interact f takes the entire input from stdin and applies f to it. The resulting string is written to the stdout device.
  interact :: (String -> String) -> IO ()

  -- | Raise an IOError in the IO monad.
  ioError :: HasCallStack => IOError -> IO a

  -- | True if the argument is too small to be represented in normalized format
  isDenormalized :: a -> Bool

  -- | True if the argument is an IEEE floating point number
  isIEEE :: a -> Bool

  -- | True if the argument is an IEEE infinity or negative infinity
  isInfinite :: a -> Bool

  -- | True if the argument is an IEEE "not-a-number" (NaN) value
  isNaN :: a -> Bool

  -- | True if the argument is an IEEE negative zero
  isNegativeZero :: a -> Bool

  -- | iterate f x returns an infinite list of repeated applications of f to x:
  iterate :: (a -> a) -> a -> [a]

  -- | \(\mathcal{O}(n)\). Extract the last element of a list, which must be finite and non-empty.
  last :: HasCallStack => [a] -> a

  -- | lcm x y is the smallest positive integer that both x and y divide.
  lcm :: Integral a => a -> a -> a

  -- | Returns the size/length of a finite structure as an Int. The default implementation just counts elements starting with the leftmost. Instances for structures that can compute the element count faster than via element-by-element counting, should provide a specialised implementation.
  length :: Foldable t => t a -> Int

  -- | The lex function reads a single lexeme from the input, discarding initial white space, and returning the characters that constitute the lexeme. If the input string contains only white space, lex returns a single successful `lexeme' consisting of the empty string. (Thus lex "" = [("","")].) If there is no legal lexeme at the beginning of the input string, lex fails (i.e. returns []).
  lex :: ReadS String

  -- | Lift a binary function to actions.
  liftA2 :: (a -> b -> c) -> f a -> f b -> f c

  -- | Splits the argument into a list of lines stripped of their terminating \n characters. The \n terminator is optional in a final non-empty line of the argument string.
  lines :: String -> [String]

  -- | Apply `Prelude.log` at type `a -> a`.
  log :: a -> a

  -- | Apply `Prelude.logBase` at type `a -> a -> a`.
  logBase :: a -> a -> a

  -- | \(\mathcal{O}(n)\). lookup key assocs looks up a key in an association list. For the result to be Nothing, the list must be finite.
  lookup :: Eq a => a -> [(a, b)] -> Maybe b

  -- | \(\mathcal{O}(n)\). map f xs is the list obtained by applying f to each element of xs, i.e.,
  map :: (a -> b) -> [a] -> [b]

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and collect the results. For a version that ignores the results see mapM_.
  mapM :: Monad m => (a -> m b) -> t a -> m (t b)

  -- | Map each element of a structure to a monadic action, evaluate these actions from left to right, and ignore the results. For a version that doesn't ignore the results see mapM.
  mapM_ :: (Foldable t, Monad m) => (a -> m b) -> t a -> m ()

  -- | An associative operation
  mappend :: a -> a -> a

  -- | Apply `Prelude.max` at type `a -> a -> a`.
  max :: a -> a -> a

  -- | Since: base-4.11.0.0
  maxBound :: a

  -- | The largest element of a non-empty structure. This function is equivalent to foldr1 max, and its behavior on structures with multiple largest elements depends on the relevant implementation of max. For the default implementation of max (max x y = if x <= y then y else x), structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen (this is equivalent to maximumBy compare).
  maximum :: Ord a => t a -> a

  -- | The maybe function takes a default value, a function, and a Maybe value. If the Maybe value is Nothing, the function returns the default value. Otherwise, it applies the function to the value inside the Just and returns the result.
  maybe :: b -> (a -> b) -> Maybe a -> b

  -- | Fold a list using the monoid.
  mconcat :: [a] -> a

  -- | Identity of mappend
  mempty :: a

  -- | Non-lexicographic ordering. This compares the lengths of the byte arrays first and uses a lexicographic ordering if the lengths are equal. Subject to change between major versions.
  min :: a -> a -> a

  -- | Apply `Prelude.minBound` at type `a`.
  minBound :: a

  -- | The least element of a non-empty structure. This function is equivalent to foldr1 min, and its behavior on structures with multiple largest elements depends on the relevant implementation of min. For the default implementation of min (min x y = if x <= y then x else y), structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen (this is equivalent to minimumBy compare).
  minimum :: Ord a => t a -> a

  -- | Integer modulus, satisfying
  mod :: a -> a -> a

  -- | Unary negation.
  negate :: a -> a

  -- | Boolean "not"
  not :: Bool -> Bool

  -- | notElem is the negation of elem.
  notElem :: (Foldable t, Eq a) => a -> t a -> Bool

  -- | Test whether the structure is empty. The default implementation is Left-associative and lazy in both the initial element and the accumulator. Thus optimised for structures where the first element can be accessed in constant time. Structures where this is not the case should have a non-default implementation.
  null :: Foldable t => t a -> Bool

  -- | Apply `Prelude.odd` at type `Integral a => a -> Bool`.
  odd :: Integral a => a -> Bool

  -- | or returns the disjunction of a container of Bools. For the result to be False, the container must be finite; True, however, results from a True value finitely far from the left end.
  or :: Foldable t => t Bool -> Bool

  -- | otherwise is defined as the value True. It helps to make guards more readable. eg.
  otherwise :: Bool

  -- | Apply `Prelude.pi` at type `a`.
  pi :: a

  -- | Predecessor of a value. For numeric types, pred subtracts 1.
  pred :: a -> a

  -- | The print function outputs a value of any printable type to the standard output device. Printable types are those that are instances of class Show; print converts values to strings for output using the show operation and adds a newline.
  print :: Show a => a -> IO ()

  -- | The product function computes the product of the numbers of a structure.
  product :: Num a => t a -> a

  -- | The function properFraction takes a real fractional number x and returns a pair (n,f) such that x = n+f, and:
  properFraction :: Integral b => a -> (b, a)

  -- | Lift a value into the Structure.
  pure :: a -> f a

  -- | Write a character to the standard output device
  putChar :: Char -> IO ()

  -- | Write a string to the standard output device
  putStr :: String -> IO ()

  -- | The same as putStr, but adds a newline character.
  putStrLn :: String -> IO ()

  -- | Integer division truncated toward zero.
  quot :: a -> a -> a

  -- | Simultaneous quot and rem.
  quotRem :: a -> a -> (a, a)

  -- | The read function reads input from a string, which must be completely consumed by the input process. read fails with an error if the parse is unsuccessful, and it is therefore discouraged from being used in real applications. Use readMaybe or readEither for safe alternatives.
  read :: Read a => String -> a

  -- | The readFile function reads a file and returns the contents of the file as a string.
  readFile :: FilePath -> IO String

  -- | The readIO function is similar to read except that it signals parse failure to the IO monad instead of terminating the program.
  readIO :: Read a => String -> IO a

  -- | The method readList is provided to allow the programmer to give a specialised way of parsing lists of values. For example, this is used by the predefined Read instance of the Char type, where values of type String are expected to use double quotes, rather than square brackets.
  readList :: ReadS [a]

  -- | The readLn function combines getLine and readIO.
  readLn :: Read a => IO a

  -- | readParen True p parses what p parses, but surrounded with parentheses.
  readParen :: Bool -> ReadS a -> ReadS a

  -- | equivalent to readsPrec with a precedence of 0.
  reads :: Read a => ReadS a

  -- | attempts to parse a value from the front of the string, returning a list of (parsed value, remaining string) pairs. If there is no successful parse, the returned list is empty.
  readsPrec :: Int -> ReadS a

  -- | General coercion to Fractional types.
  realToFrac :: (Real a, Fractional b) => a -> b

  -- | Reciprocal fraction.
  recip :: a -> a

  -- | Integer remainder, satisfying
  rem :: a -> a -> a

  -- | repeat x is an infinite list, with x the value of every element.
  repeat :: a -> [a]

  -- | replicate n x is a list of length n with x the value of every element. It is an instance of the more general genericReplicate, in which n may be of any integral type.
  replicate :: Int -> a -> [a]

  -- | Inject a value into the monadic type. This function should not be different from its default implementation as pure. The justification for the existence of this function is merely historic.
  return :: a -> m a

  -- | \(\mathcal{O}(n)\). reverse xs returns the elements of xs in reverse order. xs must be finite.
  reverse :: [a] -> [a]

  -- | round x returns the nearest integer to x; the even integer if x is equidistant between two integers
  round :: Integral b => a -> b

  -- | multiplies a floating-point number by an integer power of the radix
  scaleFloat :: Int -> a -> a

  -- | \(\mathcal{O}(n)\). scanl is similar to foldl, but returns a list of successive reduced values from the left:
  scanl :: (b -> a -> b) -> b -> [a] -> [b]

  -- | \(\mathcal{O}(n)\). scanl1 is a variant of scanl that has no starting value argument:
  scanl1 :: (a -> a -> a) -> [a] -> [a]

  -- | \(\mathcal{O}(n)\). scanr is the right-to-left dual of scanl. Note that the order of parameters on the accumulating function are reversed compared to scanl. Also note that
  scanr :: (a -> b -> b) -> b -> [a] -> [b]

  -- | \(\mathcal{O}(n)\). scanr1 is a variant of scanr that has no starting value argument.
  scanr1 :: (a -> a -> a) -> [a] -> [a]

  -- | The value of seq a b is bottom if a is bottom, and otherwise equal to b. In other words, it evaluates the first argument a to weak head normal form (WHNF). seq is usually introduced to improve performance by avoiding unneeded laziness.
  seq :: a -> b -> b

  -- | Evaluate each monadic action in the structure from left to right, and collect the results. For a version that ignores the results see sequence_.
  sequence :: Monad m => t (m a) -> m (t a)

  -- | Evaluate each monadic action in the structure from left to right, and ignore the results. For a version that doesn't ignore the results see sequence.
  sequence_ :: (Foldable t, Monad m) => t (m a) -> m ()

  -- | Evaluate each action in the structure from left to right, and collect the results. For a version that ignores the results see sequenceA_.
  sequenceA :: Applicative f => t (f a) -> f (t a)

  -- | A specialised variant of showsPrec, using precedence context zero, and returning an ordinary String.
  show :: a -> String

  -- | utility function converting a Char to a show function that simply prepends the character unchanged.
  showChar :: Char -> ShowS

  -- | The method showList is provided to allow the programmer to give a specialised way of showing lists of values. For example, this is used by the predefined Show instance of the Char type, where values of type String should be shown in double quotes, rather than between square brackets.
  showList :: [a] -> ShowS

  -- | utility function that surrounds the inner show function with parentheses when the Bool parameter is True.
  showParen :: Bool -> ShowS -> ShowS

  -- | equivalent to showsPrec with a precedence of 0.
  shows :: Show a => a -> ShowS

  -- | Convert a value to a readable String.
  showsPrec :: Int -> a -> ShowS

  -- | utility function converting a String to a show function that simply prepends the string unchanged.
  showString :: String -> ShowS

  -- | The first component of decodeFloat, scaled to lie in the open interval (-1,1), either 0.0 or of absolute value >= 1/b, where b is the floating-point radix. The behaviour is unspecified on infinite or NaN values.
  significand :: a -> a

  -- | Sign of a number. The functions abs and signum should satisfy the law:
  signum :: a -> a

  -- | Apply `Prelude.sin` at type `a -> a`.
  sin :: a -> a

  -- | Apply `Prelude.sinh` at type `a -> a`.
  sinh :: a -> a

  -- | Extract the second component of a pair.
  snd :: (a, b) -> b

  -- | span, applied to a predicate p and a list xs, returns a tuple where first element is the longest prefix (possibly empty) of xs of elements that satisfy p and second element is the remainder of the list:
  span :: (a -> Bool) -> [a] -> ([a], [a])

  -- | splitAt n xs returns a tuple where first element is xs prefix of length n and second element is the remainder of the list:
  splitAt :: Int -> [a] -> ([a], [a])

  -- | Apply `Prelude.sqrt` at type `a -> a`.
  sqrt :: a -> a

  -- | the same as flip (-).
  subtract :: Num a => a -> a -> a

  -- | Successor of a value. For numeric types, succ adds 1.
  succ :: a -> a

  -- | The sum function computes the sum of the numbers of a structure.
  sum :: Num a => t a -> a

  -- | Warning: This is a partial function, it throws an error on empty lists. Replace it with drop 1, or use pattern matching or uncons instead. Consider refactoring to use Data.List.NonEmpty.
  tail :: HasCallStack => [a] -> [a]

  -- | take n, applied to a list xs, returns the prefix of xs of length n, or xs itself if n >= length xs.
  take :: Int -> [a] -> [a]

  -- | takeWhile, applied to a predicate p and a list xs, returns the longest prefix (possibly empty) of xs of elements that satisfy p.
  takeWhile :: (a -> Bool) -> [a] -> [a]

  -- | Apply `Prelude.tan` at type `a -> a`.
  tan :: a -> a

  -- | Apply `Prelude.tanh` at type `a -> a`.
  tanh :: a -> a

  -- | Convert from an Int.
  toEnum :: Int -> a

  -- | Conversion to Integer.
  toInteger :: a -> Integer

  -- | Rational equivalent of its real argument with full precision.
  toRational :: a -> Rational

  -- | Map each element of a structure to an action, evaluate these actions from left to right, and collect the results. For a version that ignores the results see traverse_.
  traverse :: Applicative f => (a -> f b) -> t a -> f (t b)

  -- | truncate x returns the integer nearest x between zero and x
  truncate :: Integral b => a -> b

  -- | uncurry converts a curried function to a function on pairs.
  uncurry :: (a -> b -> c) -> (a, b) -> c

  -- | A special case of error. It is expected that compilers will recognize this and insert error messages which are more appropriate to the context in which undefined appears.
  undefined :: HasCallStack => a

  -- | Appends a \n character to each input string, then concatenates the results. Equivalent to foldMap (s -> s ++ "\n").
  unlines :: [String] -> String

  -- | until p f yields the result of applying f until p holds.
  until :: (a -> Bool) -> (a -> a) -> a -> a

  -- | unwords joins words with separating spaces (U+0020 SPACE).
  unwords :: [String] -> String

  -- | unzip transforms a list of pairs into a list of first components and a list of second components.
  unzip :: [(a, b)] -> ([a], [b])

  -- | The unzip3 function takes a list of triples and returns three lists of the respective components, analogous to unzip.
  unzip3 :: [(a, b, c)] -> ([a], [b], [c])

  -- | Construct an IOError value with a string describing the error. The fail method of the IO instance of the Monad class raises a userError, thus:
  userError :: String -> IOError

  -- | words breaks a string up into a list of words, which were delimited by white space (as defined by isSpace). This function trims any white spaces at the beginning and at the end.
  words :: String -> [String]

  -- | The computation writeFile file str function writes the string str, to the file file.
  writeFile :: FilePath -> String -> IO ()

  -- | \(\mathcal{O}(\min(m,n))\). zip takes two lists and returns a list of corresponding pairs.
  zip :: [a] -> [b] -> [(a, b)]

  -- | zip3 takes three lists and returns a list of triples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip3 :: [a] -> [b] -> [c] -> [(a, b, c)]

  -- | \(\mathcal{O}(\min(m,n))\). zipWith generalises zip by zipping with the function given as the first argument, instead of a tupling function.
  zipWith :: (a -> b -> c) -> [a] -> [b] -> [c]

  -- | \(\mathcal{O}(\min(l,m,n))\). The zipWith3 function takes a function which combines three elements, as well as three lists and returns a list of the function applied to corresponding elements, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith3 :: (a -> b -> c -> d) -> [a] -> [b] -> [c] -> [d]
