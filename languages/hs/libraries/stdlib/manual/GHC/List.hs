-- | Import `GHC.List` to use the exported functions from `base`.
module GHC.List where

  -- | Applied to a predicate and a list, all determines if all elements of the list satisfy the predicate. For the result to be True, the list must be finite; False, however, results from a False value for the predicate applied to an element at a finite index of a finite or infinite list.
  all :: (a -> Bool) -> [a] -> Bool

  -- | and returns the conjunction of a Boolean list. For the result to be True, the list must be finite; False, however, results from a False value at a finite index of a finite or infinite list.
  and :: [Bool] -> Bool

  -- | Applied to a predicate and a list, any determines if any element of the list satisfies the predicate. For the result to be False, the list must be finite; True, however, results from a True value for the predicate applied to an element at a finite index of a finite or infinite list.
  any :: (a -> Bool) -> [a] -> Bool

  -- | A list producer that can be fused with foldr. This function is merely
  augment :: (forall b. (a -> b -> b) -> b -> b) -> [a] -> [a]

  -- | break, applied to a predicate p and a list xs, returns a tuple where first element is longest prefix (possibly empty) of xs of elements that do not satisfy p and second element is the remainder of the list:
  break :: (a -> Bool) -> [a] -> ([a], [a])

  -- | A list producer that can be fused with foldr. This function is merely
  build :: (forall b. (a -> b -> b) -> b -> b) -> [a]

  -- | Concatenate a list of lists.
  concat :: [[a]] -> [a]

  -- | Map a function returning a list over a list and concatenate the results. concatMap can be seen as the composition of concat and map.
  concatMap :: (a -> [b]) -> [a] -> [b]

  -- | cycle ties a finite list into a circular one, or equivalently, the infinite repetition of the original list. It is the identity on infinite lists.
  cycle :: HasCallStack => [a] -> [a]

  -- | drop n xs returns the suffix of xs after the first n elements, or [] if n >= length xs.
  drop :: Int -> [a] -> [a]

  -- | dropWhile p xs returns the suffix remaining after takeWhile p xs.
  dropWhile :: (a -> Bool) -> [a] -> [a]

  -- | elem is the list membership predicate, usually written in infix form, e.g., x `elem` xs. For the result to be False, the list must be finite; True, however, results from an element equal to x found at a finite index of a finite or infinite list.
  elem :: Eq a => a -> [a] -> Bool

  -- | Apply `GHC.List.errorEmptyList` at type `HasCallStack => String -> a`.
  errorEmptyList :: HasCallStack => String -> a

  -- | \(\mathcal{O}(n)\). filter, applied to a predicate and a list, returns the list of those elements that satisfy the predicate; i.e.,
  filter :: (a -> Bool) -> [a] -> [a]

  -- | foldl, applied to a binary operator, a starting value (typically the left-identity of the operator), and a list, reduces the list using the binary operator, from left to right:
  foldl :: forall a b. (b -> a -> b) -> b -> [a] -> b

  -- | A strict version of foldl.
  foldl' :: forall a b. (b -> a -> b) -> b -> [a] -> b

  -- | foldl1 is a variant of foldl that has no starting value argument, and thus must be applied to non-empty lists. Note that unlike foldl, the accumulated value must be of the same type as the list elements.
  foldl1 :: HasCallStack => (a -> a -> a) -> [a] -> a

  -- | A strict version of foldl1.
  foldl1' :: HasCallStack => (a -> a -> a) -> [a] -> a

  -- | foldr, applied to a binary operator, a starting value (typically the right-identity of the operator), and a list, reduces the list using the binary operator, from right to left:
  foldr :: (a -> b -> b) -> b -> [a] -> b

  -- | foldr' is a variant of foldr that begins list reduction from the last element and evaluates the accumulator strictly as it unwinds the stack back to the beginning of the list. The input list must be finite, otherwise foldr' runs out of space (diverges).
  foldr' :: (a -> b -> b) -> b -> [a] -> b

  -- | foldr1 is a variant of foldr that has no starting value argument, and thus must be applied to non-empty lists. Note that unlike foldr, the accumulated value must be of the same type as the list elements.
  foldr1 :: HasCallStack => (a -> a -> a) -> [a] -> a

  -- | Warning: This is a partial function, it throws an error on empty lists. Use pattern matching, uncons or listToMaybe instead. Consider refactoring to use Data.List.NonEmpty.
  head :: HasCallStack => [a] -> a

  -- | \(\mathcal{O}(n)\). Return all the elements of a list except the last one. The list must be non-empty.
  init :: HasCallStack => [a] -> [a]

  -- | iterate f x returns an infinite list of repeated applications of f to x:
  iterate :: (a -> a) -> a -> [a]

  -- | iterate' is the strict version of iterate.
  iterate' :: (a -> a) -> a -> [a]

  -- | \(\mathcal{O}(n)\). Extract the last element of a list, which must be finite and non-empty.
  last :: HasCallStack => [a] -> a

  -- | \(\mathcal{O}(n)\). length returns the length of a finite list as an Int. It is an instance of the more general genericLength, the result type of which may be any kind of number.
  length :: [a] -> Int

  -- | \(\mathcal{O}(n)\). lookup key assocs looks up a key in an association list. For the result to be Nothing, the list must be finite.
  lookup :: Eq a => a -> [(a, b)] -> Maybe b

  -- | \(\mathcal{O}(n)\). map f xs is the list obtained by applying f to each element of xs, i.e.,
  map :: (a -> b) -> [a] -> [b]

  -- | maximum returns the maximum value from a list, which must be non-empty, finite, and of an ordered type. This function is equivalent to foldr1 max, and its behavior on lists with multiple maxima depends on the relevant implementation of max. For the default implementation of max, list order is used as a tie-breaker: if there are multiple maxima, the rightmost of them is chosen (this is equivalent to maximumBy compare).
  maximum :: (Ord a, HasCallStack) => [a] -> a

  -- | minimum returns the minimum value from a list, which must be non-empty, finite, and of an ordered type. This function is equivalent to foldr1 min, and its behavior on lists with multiple minima depends on the relevant implementation of min. For the default implementation of min, list order is used as a tie-breaker: if there are multiple minima, the leftmost of them is chosen (this is equivalent to minimumBy compare).
  minimum :: (Ord a, HasCallStack) => [a] -> a

  -- | notElem is the negation of elem.
  notElem :: Eq a => a -> [a] -> Bool

  -- | \(\mathcal{O}(1)\). Test whether a list is empty.
  null :: [a] -> Bool

  -- | or returns the disjunction of a Boolean list. For the result to be False, the list must be finite; True, however, results from a True value at a finite index of a finite or infinite list.
  or :: [Bool] -> Bool

  -- | The product function computes the product of a finite list of numbers.
  product :: Num a => [a] -> a

  -- | repeat x is an infinite list, with x the value of every element.
  repeat :: a -> [a]

  -- | replicate n x is a list of length n with x the value of every element. It is an instance of the more general genericReplicate, in which n may be of any integral type.
  replicate :: Int -> a -> [a]

  -- | \(\mathcal{O}(n)\). reverse xs returns the elements of xs in reverse order. xs must be finite.
  reverse :: [a] -> [a]

  -- | \(\mathcal{O}(n)\). scanl is similar to foldl, but returns a list of successive reduced values from the left:
  scanl :: (b -> a -> b) -> b -> [a] -> [b]

  -- | \(\mathcal{O}(n)\). A strict version of scanl.
  scanl' :: (b -> a -> b) -> b -> [a] -> [b]

  -- | \(\mathcal{O}(n)\). scanl1 is a variant of scanl that has no starting value argument:
  scanl1 :: (a -> a -> a) -> [a] -> [a]

  -- | \(\mathcal{O}(n)\). scanr is the right-to-left dual of scanl. Note that the order of parameters on the accumulating function are reversed compared to scanl. Also note that
  scanr :: (a -> b -> b) -> b -> [a] -> [b]

  -- | \(\mathcal{O}(n)\). scanr1 is a variant of scanr that has no starting value argument.
  scanr1 :: (a -> a -> a) -> [a] -> [a]

  -- | span, applied to a predicate p and a list xs, returns a tuple where first element is the longest prefix (possibly empty) of xs of elements that satisfy p and second element is the remainder of the list:
  span :: (a -> Bool) -> [a] -> ([a], [a])

  -- | splitAt n xs returns a tuple where first element is xs prefix of length n and second element is the remainder of the list:
  splitAt :: Int -> [a] -> ([a], [a])

  -- | The sum function computes the sum of a finite list of numbers.
  sum :: Num a => [a] -> a

  -- | Warning: This is a partial function, it throws an error on empty lists. Replace it with drop 1, or use pattern matching or uncons instead. Consider refactoring to use Data.List.NonEmpty.
  tail :: HasCallStack => [a] -> [a]

  -- | take n, applied to a list xs, returns the prefix of xs of length n, or xs itself if n >= length xs.
  take :: Int -> [a] -> [a]

  -- | takeWhile, applied to a predicate p and a list xs, returns the longest prefix (possibly empty) of xs of elements that satisfy p.
  takeWhile :: (a -> Bool) -> [a] -> [a]

  -- | \(\mathcal{O}(1)\). Decompose a list into its head and tail.
  uncons :: [a] -> Maybe (a, [a])

  -- | \(\mathcal{O}(n)\). Decompose a list into init and last.
  unsnoc :: [a] -> Maybe ([a], a)

  -- | unzip transforms a list of pairs into a list of first components and a list of second components.
  unzip :: [(a, b)] -> ([a], [b])

  -- | The unzip3 function takes a list of triples and returns three lists of the respective components, analogous to unzip.
  unzip3 :: [(a, b, c)] -> ([a], [b], [c])

  -- | \(\mathcal{O}(\min(m,n))\). zip takes two lists and returns a list of corresponding pairs.
  zip :: [a] -> [b] -> [(a, b)]

  -- | zip3 takes three lists and returns a list of triples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip3 :: [a] -> [b] -> [c] -> [(a, b, c)]

  -- | \(\mathcal{O}(\min(m,n))\). zipWith generalises zip by zipping with the function given as the first argument, instead of a tupling function.
  zipWith :: (a -> b -> c) -> [a] -> [b] -> [c]

  -- | \(\mathcal{O}(\min(l,m,n))\). The zipWith3 function takes a function which combines three elements, as well as three lists and returns a list of the function applied to corresponding elements, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith3 :: (a -> b -> c -> d) -> [a] -> [b] -> [c] -> [d]
