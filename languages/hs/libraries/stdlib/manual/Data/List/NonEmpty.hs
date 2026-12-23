-- | Import `Data.List.NonEmpty` to use the exported functions from `base`.
module Data.List.NonEmpty where

  -- | A monomorphic version of <> for NonEmpty.
  append :: NonEmpty a -> NonEmpty a -> NonEmpty a

  -- | Attach a list at the end of a NonEmpty.
  appendList :: NonEmpty a -> [a] -> NonEmpty a

  -- | The break p function is equivalent to span (not . p).
  break :: (a -> Bool) -> NonEmpty a -> ([a], [a])

  -- | Use compareLength xs n as a safer and faster alternative to compare (length xs) n. Similarly, it's better to write compareLength xs 10 == LT instead of length xs < 10.
  compareLength :: NonEmpty a -> Int -> Ordering

  -- | Synonym for <|.
  cons :: a -> NonEmpty a -> NonEmpty a

  -- | cycle xs returns the infinite repetition of xs:
  cycle :: NonEmpty a -> NonEmpty a

  -- | drop n xs drops the first n elements off the front of the sequence xs.
  drop :: Int -> NonEmpty a -> [a]

  -- | dropWhile p xs returns the suffix remaining after takeWhile p xs.
  dropWhile :: (a -> Bool) -> NonEmpty a -> [a]

  -- | filter p xs removes any elements from xs that do not satisfy p.
  filter :: (a -> Bool) -> NonEmpty a -> [a]

  -- | Converts a normal list to a NonEmpty stream.
  fromList :: HasCallStack => [a] -> NonEmpty a

  -- | The group function takes a stream and returns a list of streams such that flattening the resulting list is equal to the argument. Moreover, each stream in the resulting list contains only equal elements, and consecutive equal elements of the input end up in the same stream of the output list. For example, in list notation:
  group :: (Foldable f, Eq a) => f a -> [NonEmpty a]

  -- | group1 operates like group, but uses the knowledge that its input is non-empty to produce guaranteed non-empty output.
  group1 :: Eq a => NonEmpty a -> NonEmpty (NonEmpty a)

  -- | groupAllWith operates like groupWith, but sorts the list first so that each equivalence class has, at most, one list in the output
  groupAllWith :: Ord b => (a -> b) -> [a] -> [NonEmpty a]

  -- | groupAllWith1 is to groupWith1 as groupAllWith is to groupWith
  groupAllWith1 :: Ord b => (a -> b) -> NonEmpty a -> NonEmpty (NonEmpty a)

  -- | groupBy operates like group, but uses the provided equality predicate instead of ==.
  groupBy :: Foldable f => (a -> a -> Bool) -> f a -> [NonEmpty a]

  -- | groupBy1 is to group1 as groupBy is to group.
  groupBy1 :: (a -> a -> Bool) -> NonEmpty a -> NonEmpty (NonEmpty a)

  -- | groupWith operates like group, but uses the provided projection when comparing for equality
  groupWith :: (Foldable f, Eq b) => (a -> b) -> f a -> [NonEmpty a]

  -- | groupWith1 is to group1 as groupWith is to group
  groupWith1 :: Eq b => (a -> b) -> NonEmpty a -> NonEmpty (NonEmpty a)

  -- | Extract the first element of the stream.
  head :: NonEmpty a -> a

  -- | Extract everything except the last element of the stream.
  init :: NonEmpty a -> [a]

  -- | The inits function takes a stream xs and returns all the finite prefixes of xs, starting with the shortest. The result is NonEmpty because the result always contains the empty list as the first element.
  inits :: Foldable f => f a -> NonEmpty [a]

  -- | The inits1 function takes a NonEmpty stream xs and returns all the NonEmpty finite prefixes of xs, starting with the shortest.
  inits1 :: NonEmpty a -> NonEmpty (NonEmpty a)

  -- | insert x xs inserts x into the last position in xs where it is still less than or equal to the next element. In particular, if the list is sorted beforehand, the result will also be sorted.
  insert :: (Foldable f, Ord a) => a -> f a -> NonEmpty a

  -- | 'intersperse x xs' alternates elements of the list with copies of x.
  intersperse :: a -> NonEmpty a -> NonEmpty a

  -- | The isPrefixOf function returns True if the first argument is a prefix of the second.
  isPrefixOf :: Eq a => [a] -> NonEmpty a -> Bool

  -- | iterate f x produces the infinite sequence of repeated applications of f to x.
  iterate :: (a -> a) -> a -> NonEmpty a

  -- | Extract the last element of the stream.
  last :: NonEmpty a -> a

  -- | Number of elements in NonEmpty list.
  length :: NonEmpty a -> Int

  -- | Map a function over a NonEmpty stream.
  map :: (a -> b) -> NonEmpty a -> NonEmpty b

  -- | nonEmpty efficiently turns a normal list into a NonEmpty stream, producing Nothing if the input is empty.
  nonEmpty :: [a] -> Maybe (NonEmpty a)

  -- | The nub function removes duplicate elements from a list. In particular, it keeps only the first occurrence of each element. (The name nub means 'essence'.) It is a special case of nubBy, which allows the programmer to supply their own inequality test.
  nub :: Eq a => NonEmpty a -> NonEmpty a

  -- | The nubBy function behaves just like nub, except it uses a user-supplied equality predicate instead of the overloaded == function.
  nubBy :: (a -> a -> Bool) -> NonEmpty a -> NonEmpty a

  -- | The partition function takes a predicate p and a stream xs, and returns a pair of lists. The first list corresponds to the elements of xs for which p holds; the second corresponds to the elements of xs for which p does not hold.
  partition :: (a -> Bool) -> NonEmpty a -> ([a], [a])

  -- | The permutations function returns the list of all permutations of the argument.
  permutations :: [a] -> NonEmpty [a]

  -- | permutations1 operates like permutations, but uses the knowledge that its input is non-empty to produce output where every element is non-empty.
  permutations1 :: NonEmpty a -> NonEmpty (NonEmpty a)

  -- | Attach a list at the beginning of a NonEmpty.
  prependList :: [a] -> NonEmpty a -> NonEmpty a

  -- | repeat x returns a constant stream, where all elements are equal to x.
  repeat :: a -> NonEmpty a

  -- | reverse a finite NonEmpty stream.
  reverse :: NonEmpty a -> NonEmpty a

  -- | scanl is similar to foldl, but returns a stream of successive reduced values from the left:
  scanl :: Foldable f => (b -> a -> b) -> b -> f a -> NonEmpty b

  -- | scanl1 is a variant of scanl that has no starting value argument:
  scanl1 :: (a -> a -> a) -> NonEmpty a -> NonEmpty a

  -- | scanr is the right-to-left dual of scanl. Note that
  scanr :: Foldable f => (a -> b -> b) -> b -> f a -> NonEmpty b

  -- | scanr1 is a variant of scanr that has no starting value argument.
  scanr1 :: (a -> a -> a) -> NonEmpty a -> NonEmpty a

  -- | Construct a NonEmpty list from a single element.
  singleton :: a -> NonEmpty a

  -- | some1 x sequences x one or more times.
  some1 :: Alternative f => f a -> f (NonEmpty a)

  -- | Sort a stream.
  sort :: Ord a => NonEmpty a -> NonEmpty a

  -- | sortBy for NonEmpty, behaves the same as sortBy
  sortBy :: (a -> a -> Ordering) -> NonEmpty a -> NonEmpty a

  -- | Sort a NonEmpty on a user-supplied projection of its elements. See sortOn for more detailed information.
  sortOn :: Ord b => (a -> b) -> NonEmpty a -> NonEmpty a

  -- | sortWith for NonEmpty, behaves the same as:
  sortWith :: Ord o => (a -> o) -> NonEmpty a -> NonEmpty a

  -- | span p xs returns the longest prefix of xs that satisfies p, together with the remainder of the stream.
  span :: (a -> Bool) -> NonEmpty a -> ([a], [a])

  -- | splitAt n xs returns a pair consisting of the prefix of xs of length n and the remaining stream immediately following this prefix.
  splitAt :: Int -> NonEmpty a -> ([a], [a])

  -- | Extract the possibly-empty tail of the stream.
  tail :: NonEmpty a -> [a]

  -- | The tails function takes a stream xs and returns all the suffixes of xs, starting with the longest. The result is NonEmpty because the result always contains the empty list as the last element.
  tails :: Foldable f => f a -> NonEmpty [a]

  -- | The tails1 function takes a NonEmpty stream xs and returns all the non-empty suffixes of xs, starting with the longest.
  tails1 :: NonEmpty a -> NonEmpty (NonEmpty a)

  -- | take n xs returns the first n elements of xs.
  take :: Int -> NonEmpty a -> [a]

  -- | takeWhile p xs returns the longest prefix of the stream xs for which the predicate p holds.
  takeWhile :: (a -> Bool) -> NonEmpty a -> [a]

  -- | Convert a stream to a normal list efficiently.
  toList :: NonEmpty a -> [a]

  -- | transpose for NonEmpty, behaves the same as transpose The rows/columns need not be the same length, in which case > transpose . transpose /= id
  transpose :: NonEmpty (NonEmpty a) -> NonEmpty (NonEmpty a)

  -- | uncons produces the first element of the stream, and a stream of the remaining elements, if any.
  uncons :: NonEmpty a -> (a, Maybe (NonEmpty a))

  -- | Deprecated: Use unfoldr
  unfold :: (a -> (b, Maybe a)) -> a -> NonEmpty b

  -- | The unfoldr function is analogous to Data.List's unfoldr operation.
  unfoldr :: (a -> (b, Maybe a)) -> a -> NonEmpty b

  -- | The unzip function is the inverse of the zip function.
  unzip :: NonEmpty (a, b) -> (NonEmpty a, NonEmpty b)

  -- | Compute n-ary logic exclusive OR operation on NonEmpty list.
  xor :: NonEmpty Bool -> Bool

  -- | The zip function takes two streams and returns a stream of corresponding pairs.
  zip :: NonEmpty a -> NonEmpty b -> NonEmpty (a, b)

  -- | The zipWith function generalizes zip. Rather than tupling the elements, the elements are combined using the function passed as the first argument.
  zipWith :: (a -> b -> c) -> NonEmpty a -> NonEmpty b -> NonEmpty c
