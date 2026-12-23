-- | Import `Data.List` to use the exported functions from `base`.
module Data.List where

  -- | Determines whether all elements of the structure satisfy the predicate.
  all :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | and returns the conjunction of a container of Bools. For the result to be True, the container must be finite; False, however, results from a False value finitely far from the left end.
  and :: Foldable t => t Bool -> Bool

  -- | Determines whether any element of the structure satisfies the predicate.
  any :: Foldable t => (a -> Bool) -> t a -> Bool

  -- | break, applied to a predicate p and a list xs, returns a tuple where first element is longest prefix (possibly empty) of xs of elements that do not satisfy p and second element is the remainder of the list:
  break :: (a -> Bool) -> [a] -> ([a], [a])

  -- | Use compareLength xs n as a safer and faster alternative to compare (length xs) n. Similarly, it's better to write compareLength xs 10 == LT instead of length xs < 10.
  compareLength :: [a] -> Int -> Ordering

  -- | The concatenation of all the elements of a container of lists.
  concat :: Foldable t => t [a] -> [a]

  -- | Map a function over all the elements of a container and concatenate the resulting lists.
  concatMap :: Foldable t => (a -> [b]) -> t a -> [b]

  -- | cycle ties a finite list into a circular one, or equivalently, the infinite repetition of the original list. It is the identity on infinite lists.
  cycle :: HasCallStack => [a] -> [a]

  -- | \(\mathcal{O}(n)\). delete x removes the first occurrence of x from its list argument.
  delete :: Eq a => a -> [a] -> [a]

  -- | \(\mathcal{O}(n)\). The deleteBy function behaves like delete, but takes a user-supplied equality predicate.
  deleteBy :: (a -> a -> Bool) -> a -> [a] -> [a]

  -- | The deleteFirstsBy function takes a predicate and two lists and returns the first list with the first occurrence of each element of the second list removed. This is the non-overloaded version of (\\).
  deleteFirstsBy :: (a -> a -> Bool) -> [a] -> [a] -> [a]

  -- | drop n xs returns the suffix of xs after the first n elements, or [] if n >= length xs.
  drop :: Int -> [a] -> [a]

  -- | dropWhile p xs returns the suffix remaining after takeWhile p xs.
  dropWhile :: (a -> Bool) -> [a] -> [a]

  -- | The dropWhileEnd function drops the largest suffix of a list in which the given predicate holds for all elements.
  dropWhileEnd :: (a -> Bool) -> [a] -> [a]

  -- | Does the element occur in the structure?
  elem :: (Foldable t, Eq a) => a -> t a -> Bool

  -- | The elemIndex function returns the index of the first element in the given list which is equal (by ==) to the query element, or Nothing if there is no such element. For the result to be Nothing, the list must be finite.
  elemIndex :: Eq a => a -> [a] -> Maybe Int

  -- | The elemIndices function extends elemIndex, by returning the indices of all elements equal to the query element, in ascending order.
  elemIndices :: Eq a => a -> [a] -> [Int]

  -- | \(\mathcal{O}(n)\). filter, applied to a predicate and a list, returns the list of those elements that satisfy the predicate; i.e.,
  filter :: (a -> Bool) -> [a] -> [a]

  -- | The find function takes a predicate and a structure and returns the leftmost element of the structure matching the predicate, or Nothing if there is no such element.
  find :: Foldable t => (a -> Bool) -> t a -> Maybe a

  -- | The findIndex function takes a predicate and a list and returns the index of the first element in the list satisfying the predicate, or Nothing if there is no such element. For the result to be Nothing, the list must be finite.
  findIndex :: (a -> Bool) -> [a] -> Maybe Int

  -- | The findIndices function extends findIndex, by returning the indices of all elements satisfying the predicate, in ascending order.
  findIndices :: (a -> Bool) -> [a] -> [Int]

  -- | Left-associative fold of a structure, lazy in the accumulator. This is rarely what you want, but can work well for structures with efficient right-to-left sequencing and an operator that is lazy in its left argument.
  foldl :: Foldable t => (b -> a -> b) -> b -> t a -> b

  -- | Left-associative fold of a structure but with strict application of the operator.
  foldl' :: Foldable t => (b -> a -> b) -> b -> t a -> b

  -- | A variant of foldl that has no base case, and thus may only be applied to non-empty structures.
  foldl1 :: Foldable t => (a -> a -> a) -> t a -> a

  -- | A strict version of foldl1.
  foldl1' :: HasCallStack => (a -> a -> a) -> [a] -> a

  -- | Right-associative fold of a structure, lazy in the accumulator.
  foldr :: Foldable t => (a -> b -> b) -> b -> t a -> b

  -- | A variant of foldr that has no base case, and thus may only be applied to non-empty structures.
  foldr1 :: Foldable t => (a -> a -> a) -> t a -> a

  -- | The genericDrop function is an overloaded version of drop, which accepts any Integral value as the number of elements to drop.
  genericDrop :: Integral i => i -> [a] -> [a]

  -- | The genericIndex function is an overloaded version of !!, which accepts any Integral value as the index.
  genericIndex :: Integral i => [a] -> i -> a

  -- | \(\mathcal{O}(n)\). The genericLength function is an overloaded version of length. In particular, instead of returning an Int, it returns any type which is an instance of Num. It is, however, less efficient than length.
  genericLength :: Num i => [a] -> i

  -- | The genericReplicate function is an overloaded version of replicate, which accepts any Integral value as the number of repetitions to make.
  genericReplicate :: Integral i => i -> a -> [a]

  -- | The genericSplitAt function is an overloaded version of splitAt, which accepts any Integral value as the position at which to split.
  genericSplitAt :: Integral i => i -> [a] -> ([a], [a])

  -- | The genericTake function is an overloaded version of take, which accepts any Integral value as the number of elements to take.
  genericTake :: Integral i => i -> [a] -> [a]

  -- | The group function takes a list and returns a list of lists such that the concatenation of the result is equal to the argument. Moreover, each sublist in the result is non-empty, all elements are equal to the first one, and consecutive equal elements of the input end up in the same element of the output list.
  group :: Eq a => [a] -> [[a]]

  -- | The groupBy function is the non-overloaded version of group.
  groupBy :: (a -> a -> Bool) -> [a] -> [[a]]

  -- | Warning: This is a partial function, it throws an error on empty lists. Use pattern matching, uncons or listToMaybe instead. Consider refactoring to use Data.List.NonEmpty.
  head :: HasCallStack => [a] -> a

  -- | \(\mathcal{O}(n)\). Return all the elements of a list except the last one. The list must be non-empty.
  init :: HasCallStack => [a] -> [a]

  -- | The inits function returns all initial segments of the argument, shortest first.
  inits :: [a] -> [[a]]

  -- | The inits1 function returns all non-empty initial segments of the argument, shortest first.
  inits1 :: [a] -> [NonEmpty a]

  -- | \(\mathcal{O}(n)\). The insert function takes an element and a list and inserts the element into the list at the first position where it is less than or equal to the next element. In particular, if the list is sorted before the call, the result will also be sorted. It is a special case of insertBy, which allows the programmer to supply their own comparison function.
  insert :: Ord a => a -> [a] -> [a]

  -- | \(\mathcal{O}(n)\). The non-overloaded version of insert.
  insertBy :: (a -> a -> Ordering) -> a -> [a] -> [a]

  -- | intercalate xs xss is equivalent to (concat (intersperse xs xss)). It inserts the list xs in between the lists in xss and concatenates the result.
  intercalate :: [a] -> [[a]] -> [a]

  -- | The intersect function takes the list intersection of two lists. It is a special case of intersectBy, which allows the programmer to supply their own equality test.
  intersect :: Eq a => [a] -> [a] -> [a]

  -- | The intersectBy function is the non-overloaded version of intersect. It is productive for infinite arguments only if the first one is a subset of the second.
  intersectBy :: (a -> a -> Bool) -> [a] -> [a] -> [a]

  -- | \(\mathcal{O}(n)\). The intersperse function takes an element and a list and `intersperses' that element between the elements of the list.
  intersperse :: a -> [a] -> [a]

  -- | The isInfixOf function takes two lists and returns True iff the first list is contained, wholly and intact, anywhere within the second.
  isInfixOf :: Eq a => [a] -> [a] -> Bool

  -- | \(\mathcal{O}(\min(m,n))\). The isPrefixOf function takes two lists and returns True iff the first list is a prefix of the second.
  isPrefixOf :: Eq a => [a] -> [a] -> Bool

  -- | The isSubsequenceOf function takes two lists and returns True if all the elements of the first list occur, in order, in the second. The elements do not have to occur consecutively.
  isSubsequenceOf :: Eq a => [a] -> [a] -> Bool

  -- | The isSuffixOf function takes two lists and returns True iff the first list is a suffix of the second.
  isSuffixOf :: Eq a => [a] -> [a] -> Bool

  -- | iterate f x returns an infinite list of repeated applications of f to x:
  iterate :: (a -> a) -> a -> [a]

  -- | iterate' is the strict version of iterate.
  iterate' :: (a -> a) -> a -> [a]

  -- | \(\mathcal{O}(n)\). Extract the last element of a list, which must be finite and non-empty.
  last :: HasCallStack => [a] -> a

  -- | Returns the size/length of a finite structure as an Int. The default implementation just counts elements starting with the leftmost. Instances for structures that can compute the element count faster than via element-by-element counting, should provide a specialised implementation.
  length :: Foldable t => t a -> Int

  -- | Splits the argument into a list of lines stripped of their terminating \n characters. The \n terminator is optional in a final non-empty line of the argument string.
  lines :: String -> [String]

  -- | \(\mathcal{O}(n)\). lookup key assocs looks up a key in an association list. For the result to be Nothing, the list must be finite.
  lookup :: Eq a => a -> [(a, b)] -> Maybe b

  -- | \(\mathcal{O}(n)\). map f xs is the list obtained by applying f to each element of xs, i.e.,
  map :: (a -> b) -> [a] -> [b]

  -- | The mapAccumL function behaves like a combination of fmap and foldl; it applies a function to each element of a structure, passing an accumulating parameter from left to right, and returning a final value of this accumulator together with the new structure.
  mapAccumL :: Traversable t => (s -> a -> (s, b)) -> s -> t a -> (s, t b)

  -- | The mapAccumR function behaves like a combination of fmap and foldr; it applies a function to each element of a structure, passing an accumulating parameter from right to left, and returning a final value of this accumulator together with the new structure.
  mapAccumR :: Traversable t => (s -> a -> (s, b)) -> s -> t a -> (s, t b)

  -- | The largest element of a non-empty structure. This function is equivalent to foldr1 max, and its behavior on structures with multiple largest elements depends on the relevant implementation of max. For the default implementation of max (max x y = if x <= y then y else x), structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen (this is equivalent to maximumBy compare).
  maximum :: (Foldable t, Ord a) => t a -> a

  -- | The largest element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple largest elements, the rightmost of them is chosen.
  maximumBy :: Foldable t => (a -> a -> Ordering) -> t a -> a

  -- | The least element of a non-empty structure. This function is equivalent to foldr1 min, and its behavior on structures with multiple largest elements depends on the relevant implementation of min. For the default implementation of min (min x y = if x <= y then x else y), structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen (this is equivalent to minimumBy compare).
  minimum :: (Foldable t, Ord a) => t a -> a

  -- | The least element of a non-empty structure with respect to the given comparison function. Structure order is used as a tie-breaker: if there are multiple least elements, the leftmost of them is chosen.
  minimumBy :: Foldable t => (a -> a -> Ordering) -> t a -> a

  -- | notElem is the negation of elem.
  notElem :: (Foldable t, Eq a) => a -> t a -> Bool

  -- | \(\mathcal{O}(n^2)\). The nub function removes duplicate elements from a list. In particular, it keeps only the first occurrence of each element. (The name nub means `essence'.) It is a special case of nubBy, which allows the programmer to supply their own equality test.
  nub :: Eq a => [a] -> [a]

  -- | The nubBy function behaves just like nub, except it uses a user-supplied equality predicate instead of the overloaded (==) function.
  nubBy :: (a -> a -> Bool) -> [a] -> [a]

  -- | Test whether the structure is empty. The default implementation is Left-associative and lazy in both the initial element and the accumulator. Thus optimised for structures where the first element can be accessed in constant time. Structures where this is not the case should have a non-default implementation.
  null :: Foldable t => t a -> Bool

  -- | or returns the disjunction of a container of Bools. For the result to be False, the container must be finite; True, however, results from a True value finitely far from the left end.
  or :: Foldable t => t Bool -> Bool

  -- | The partition function takes a predicate and a list, and returns the pair of lists of elements which do and do not satisfy the predicate, respectively; i.e.,
  partition :: (a -> Bool) -> [a] -> ([a], [a])

  -- | The permutations function returns the list of all permutations of the argument.
  permutations :: [a] -> [[a]]

  -- | The product function computes the product of the numbers of a structure.
  product :: (Foldable t, Num a) => t a -> a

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

  -- | Construct a list from a single element.
  singleton :: a -> [a]

  -- | The sort function implements a stable sorting algorithm. It is a special case of sortBy, which allows the programmer to supply their own comparison function.
  sort :: Ord a => [a] -> [a]

  -- | The sortBy function is the non-overloaded version of sort. The argument must be finite.
  sortBy :: (a -> a -> Ordering) -> [a] -> [a]

  -- | Sort a list by comparing the results of a key function applied to each element. sortOn f is equivalent to sortBy (comparing f), but has the performance advantage of only evaluating f once for each element in the input list. This is called the decorate-sort-undecorate paradigm, or Schwartzian transform.
  sortOn :: Ord b => (a -> b) -> [a] -> [a]

  -- | span, applied to a predicate p and a list xs, returns a tuple where first element is the longest prefix (possibly empty) of xs of elements that satisfy p and second element is the remainder of the list:
  span :: (a -> Bool) -> [a] -> ([a], [a])

  -- | splitAt n xs returns a tuple where first element is xs prefix of length n and second element is the remainder of the list:
  splitAt :: Int -> [a] -> ([a], [a])

  -- | \(\mathcal{O}(\min(m,n))\). The stripPrefix function drops the given prefix from a list. It returns Nothing if the list did not start with the prefix given, or Just the list after the prefix, if it does.
  stripPrefix :: Eq a => [a] -> [a] -> Maybe [a]

  -- | The subsequences function returns the list of all subsequences of the argument.
  subsequences :: [a] -> [[a]]

  -- | The sum function computes the sum of the numbers of a structure.
  sum :: (Foldable t, Num a) => t a -> a

  -- | Warning: This is a partial function, it throws an error on empty lists. Replace it with drop 1, or use pattern matching or uncons instead. Consider refactoring to use Data.List.NonEmpty.
  tail :: HasCallStack => [a] -> [a]

  -- | \(\mathcal{O}(n)\). The tails function returns all final segments of the argument, longest first.
  tails :: [a] -> [[a]]

  -- | \(\mathcal{O}(n)\). The tails1 function returns all non-empty final segments of the argument, longest first.
  tails1 :: [a] -> [NonEmpty a]

  -- | take n, applied to a list xs, returns the prefix of xs of length n, or xs itself if n >= length xs.
  take :: Int -> [a] -> [a]

  -- | takeWhile, applied to a predicate p and a list xs, returns the longest prefix (possibly empty) of xs of elements that satisfy p.
  takeWhile :: (a -> Bool) -> [a] -> [a]

  -- | The transpose function transposes the rows and columns of its argument.
  transpose :: [[a]] -> [[a]]

  -- | \(\mathcal{O}(1)\). Decompose a list into its head and tail.
  uncons :: [a] -> Maybe (a, [a])

  -- | The unfoldr function is a `dual' to foldr: while foldr reduces a list to a summary value, unfoldr builds a list from a seed value. The function takes the element and returns Nothing if it is done producing the list or returns Just (a,b), in which case, a is a prepended to the list and b is used as the next element in a recursive call. For example,
  unfoldr :: (b -> Maybe (a, b)) -> b -> [a]

  -- | The union function returns the list union of the two lists. It is a special case of unionBy, which allows the programmer to supply their own equality test.
  union :: Eq a => [a] -> [a] -> [a]

  -- | The unionBy function is the non-overloaded version of union. Both arguments may be infinite.
  unionBy :: (a -> a -> Bool) -> [a] -> [a] -> [a]

  -- | Appends a \n character to each input string, then concatenates the results. Equivalent to foldMap (s -> s ++ "\n").
  unlines :: [String] -> String

  -- | \(\mathcal{O}(n)\). Decompose a list into init and last.
  unsnoc :: [a] -> Maybe ([a], a)

  -- | unwords joins words with separating spaces (U+0020 SPACE).
  unwords :: [String] -> String

  -- | unzip transforms a list of pairs into a list of first components and a list of second components.
  unzip :: [(a, b)] -> ([a], [b])

  -- | The unzip3 function takes a list of triples and returns three lists of the respective components, analogous to unzip.
  unzip3 :: [(a, b, c)] -> ([a], [b], [c])

  -- | The unzip4 function takes a list of quadruples and returns four lists, analogous to unzip.
  unzip4 :: [(a, b, c, d)] -> ([a], [b], [c], [d])

  -- | The unzip5 function takes a list of five-tuples and returns five lists, analogous to unzip.
  unzip5 :: [(a, b, c, d, e)] -> ([a], [b], [c], [d], [e])

  -- | The unzip6 function takes a list of six-tuples and returns six lists, analogous to unzip.
  unzip6 :: [(a, b, c, d, e, f)] -> ([a], [b], [c], [d], [e], [f])

  -- | The unzip7 function takes a list of seven-tuples and returns seven lists, analogous to unzip.
  unzip7 :: [(a, b, c, d, e, f, g)] -> ([a], [b], [c], [d], [e], [f], [g])

  -- | words breaks a string up into a list of words, which were delimited by white space (as defined by isSpace). This function trims any white spaces at the beginning and at the end.
  words :: String -> [String]

  -- | \(\mathcal{O}(\min(m,n))\). zip takes two lists and returns a list of corresponding pairs.
  zip :: [a] -> [b] -> [(a, b)]

  -- | zip3 takes three lists and returns a list of triples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip3 :: [a] -> [b] -> [c] -> [(a, b, c)]

  -- | The zip4 function takes four lists and returns a list of quadruples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip4 :: [a] -> [b] -> [c] -> [d] -> [(a, b, c, d)]

  -- | The zip5 function takes five lists and returns a list of five-tuples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip5 :: [a] -> [b] -> [c] -> [d] -> [e] -> [(a, b, c, d, e)]

  -- | The zip6 function takes six lists and returns a list of six-tuples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip6 :: [a] -> [b] -> [c] -> [d] -> [e] -> [f] -> [(a, b, c, d, e, f)]

  -- | The zip7 function takes seven lists and returns a list of seven-tuples, analogous to zip. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zip7 :: [a] -> [b] -> [c] -> [d] -> [e] -> [f] -> [g] -> [(a, b, c, d, e, f, g)]

  -- | \(\mathcal{O}(\min(m,n))\). zipWith generalises zip by zipping with the function given as the first argument, instead of a tupling function.
  zipWith :: (a -> b -> c) -> [a] -> [b] -> [c]

  -- | \(\mathcal{O}(\min(l,m,n))\). The zipWith3 function takes a function which combines three elements, as well as three lists and returns a list of the function applied to corresponding elements, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith3 :: (a -> b -> c -> d) -> [a] -> [b] -> [c] -> [d]

  -- | The zipWith4 function takes a function which combines four elements, as well as four lists and returns a list of their point-wise combination, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith4 :: (a -> b -> c -> d -> e) -> [a] -> [b] -> [c] -> [d] -> [e]

  -- | The zipWith5 function takes a function which combines five elements, as well as five lists and returns a list of their point-wise combination, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith5 :: (a -> b -> c -> d -> e -> f) -> [a] -> [b] -> [c] -> [d] -> [e] -> [f]

  -- | The zipWith6 function takes a function which combines six elements, as well as six lists and returns a list of their point-wise combination, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith6 :: (a -> b -> c -> d -> e -> f -> g) -> [a] -> [b] -> [c] -> [d] -> [e] -> [f] -> [g]

  -- | The zipWith7 function takes a function which combines seven elements, as well as seven lists and returns a list of their point-wise combination, analogous to zipWith. It is capable of list fusion, but it is restricted to its first list argument and its resulting list.
  zipWith7 :: (a -> b -> c -> d -> e -> f -> g -> h) -> [a] -> [b] -> [c] -> [d] -> [e] -> [f] -> [g] -> [h]
