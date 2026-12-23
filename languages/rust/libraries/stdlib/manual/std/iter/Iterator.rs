use std::iter::Iterator;

/// A trait for dealing with iterators.
impl Iterator {

  /// Advances the iterator by n elements.
  pub fn advance_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Tests if every element of the iterator matches a predicate.
  pub fn all(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Tests if any element of the iterator matches a predicate.
  pub fn any(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Returns an iterator over N elements of the iterator at a time.
  pub fn array_chunks(self) -> ArrayChunks<Self, N> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates a “by reference” adapter for this instance of Iterator.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Takes two iterators and creates a new iterator over both in sequence.
  pub fn chain(self, other: U) -> Chain<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator<Item = Self::Item>, { unimplemented!() }

  /// Creates an iterator which clones all of its elements.
  pub fn cloned(self) -> Cloned<Self> ⓘwhere T: Clone + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Lexicographically compares the elements of this Iterator with those of another.
  pub fn cmp(self, other: I) -> Orderingwhere I: IntoIterator<Item = Self::Item>, Self::Item: Ord, Self: Sized, { unimplemented!() }

  /// Lexicographically compares the elements of this Iterator with those of another with respect to the specified comparison function.
  pub fn cmp_by(self, other: I, cmp: F) -> Orderingwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Ordering, { unimplemented!() }

  /// Transforms an iterator into a collection.
  pub fn collect(self) -> Bwhere B: FromIterator<Self::Item>, Self: Sized, { unimplemented!() }

  /// Collects all the items from an iterator into a collection.
  pub fn collect_into(self, collection: &mut E) -> &mut Ewhere E: Extend<Self::Item>, Self: Sized, { unimplemented!() }

  /// Creates an iterator which copies all of its elements.
  pub fn copied(self) -> Copied<Self> ⓘwhere T: Copy + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Consumes the iterator, counting the number of iterations and returning it.
  pub fn count(self) -> usizewhere Self: Sized, { unimplemented!() }

  /// Repeats an iterator endlessly.
  pub fn cycle(self) -> Cycle<Self> ⓘwhere Self: Sized + Clone, { unimplemented!() }

  /// Creates an iterator which gives the current iteration count as well as the next value.
  pub fn enumerate(self) -> Enumerate<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are equal to those of another.
  pub fn eq(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are equal to those of another with respect to the specified equality function.
  pub fn eq_by(self, other: I, eq: F) -> boolwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> bool, { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element should be yielded.
  pub fn filter(self, predicate: P) -> Filter<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Creates an iterator that both filters and maps.
  pub fn filter_map(self, f: F) -> FilterMap<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Searches for an element of an iterator that satisfies a predicate.
  pub fn find(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Applies function to the elements of iterator and returns the first non-none result.
  pub fn find_map(&mut self, f: F) -> Option<B>where Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Creates an iterator that works like map, but flattens nested structure.
  pub fn flat_map(self, f: F) -> FlatMap<Self, U, F> ⓘwhere Self: Sized, U: IntoIterator, F: FnMut(Self::Item) -> U, { unimplemented!() }

  /// Creates an iterator that flattens nested structure.
  pub fn flatten(self) -> Flatten<Self> ⓘwhere Self: Sized, Self::Item: IntoIterator, { unimplemented!() }

  /// Folds every element into an accumulator by applying an operation, returning the final result.
  pub fn fold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// Calls a closure on each element of an iterator.
  pub fn for_each(self, f: F) -> () { unimplemented!() }

  /// Creates an iterator which ends after the first None.
  pub fn fuse(self) -> Fuse<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are lexicographically greater than or equal to those of another.
  pub fn ge(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are lexicographically greater than those of another.
  pub fn gt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Does something with each element of an iterator, passing the value on.
  pub fn inspect(self, f: F) -> Inspect<Self, F> ⓘwhere Self: Sized, F: FnMut(&Self::Item), { unimplemented!() }

  /// Creates a new iterator which places a copy of separator between items of the original iterator.
  pub fn intersperse(self, separator: Self::Item) -> Intersperse<Self> ⓘwhere Self: Sized, Self::Item: Clone, { unimplemented!() }

  /// Creates a new iterator which places an item generated by separator between items of the original iterator.
  pub fn intersperse_with(self, separator: G) -> IntersperseWith<Self, G> ⓘwhere Self: Sized, G: FnMut() -> Self::Item, { unimplemented!() }

  /// Checks if the elements of this iterator are partitioned according to the given predicate, such that all those that return true precede all those that return false.
  pub fn is_partitioned(self, predicate: P) -> boolwhere Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Checks if the elements of this iterator are sorted.
  pub fn is_sorted(self) -> boolwhere Self: Sized, Self::Item: PartialOrd, { unimplemented!() }

  /// Checks if the elements of this iterator are sorted using the given comparator function.
  pub fn is_sorted_by(self, compare: F) -> boolwhere Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> bool, { unimplemented!() }

  /// Checks if the elements of this iterator are sorted using the given key extraction function.
  pub fn is_sorted_by_key(self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> K, K: PartialOrd, { unimplemented!() }

  /// Consumes the iterator, returning the last element.
  pub fn last(self) -> Option<Self::Item>where Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are lexicographically less or equal to those of another.
  pub fn le(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Determines if the elements of this Iterator are lexicographically less than those of another.
  pub fn lt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Takes a closure and creates an iterator which calls that closure on each element.
  pub fn map(self, f: F) -> Map<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> B, { unimplemented!() }

  /// Creates an iterator that both yields elements based on a predicate and maps.
  pub fn map_while(self, predicate: P) -> MapWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Calls the given function f for each contiguous window of size N over self and returns an iterator over the outputs of f. Like slice::windows(), the windows during mapping overlap as well.
  pub fn map_windows(self, f: F) -> MapWindows<Self, F, N> ⓘwhere Self: Sized, F: FnMut(&[Self::Item { unimplemented!() }

  /// Returns the maximum element of an iterator.
  pub fn max(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Returns the element that gives the maximum value with respect to the specified comparison function.
  pub fn max_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Returns the element that gives the maximum value from the specified function.
  pub fn max_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Returns the minimum element of an iterator.
  pub fn min(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Returns the element that gives the minimum value with respect to the specified comparison function.
  pub fn min_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Returns the element that gives the minimum value from the specified function.
  pub fn min_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Determines if the elements of this Iterator are not equal to those of another.
  pub fn ne(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Advances the iterator and returns the next value.
  pub fn next(&mut self) -> Option<Self::Item> { unimplemented!() }

  /// Advances the iterator and returns an array containing the next N values.
  pub fn next_chunk( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Returns the nth element of the iterator.
  pub fn nth(&mut self, n: usize) -> Option<Self::Item> { unimplemented!() }

  /// Lexicographically compares the PartialOrd elements of this Iterator with those of another. The comparison works like short-circuit evaluation, returning a result without comparing the remaining elements. As soon as an order can be determined, the evaluation stops and a result is returned.
  pub fn partial_cmp(self, other: I) -> Option<Ordering>where I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Lexicographically compares the elements of this Iterator with those of another with respect to the specified comparison function.
  pub fn partial_cmp_by(self, other: I, partial_cmp: F) -> Option<Ordering>where Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Option<Ordering>, { unimplemented!() }

  /// Consumes an iterator, creating two collections from it.
  pub fn partition(self, f: F) -> (B, B)where Self: Sized, B: Default + Extend<Self::Item>, F: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Reorders the elements of this iterator in-place according to the given predicate, such that all those that return true precede all those that return false. Returns the number of true elements found.
  pub fn partition_in_place(self, predicate: P) -> usizewhere T: 'a, Self: Sized + DoubleEndedIterator<Item = &'a mut T>, P: FnMut(&T) -> bool, { unimplemented!() }

  /// Creates an iterator which can use the peek and peek_mut methods to look at the next element of the iterator without consuming it. See their documentation for more information.
  pub fn peekable(self) -> Peekable<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Searches for an element in an iterator, returning its index.
  pub fn position(&mut self, predicate: P) -> Option<usize>where Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Iterates over the entire iterator, multiplying all the elements.
  pub fn product(self) -> Pwhere Self: Sized, P: Product<Self::Item>, { unimplemented!() }

  /// Reduces the elements to a single one, by repeatedly applying a reducing operation.
  pub fn reduce(self, f: F) -> Option<Self::Item>where Self: Sized, F: FnMut(Self::Item, Self::Item) -> Self::Item, { unimplemented!() }

  /// Reverses an iterator’s direction.
  pub fn rev(self) -> Rev<Self> ⓘwhere Self: Sized + DoubleEndedIterator, { unimplemented!() }

  /// Searches for an element in an iterator from the right, returning its index.
  pub fn rposition(&mut self, predicate: P) -> Option<usize>where P: FnMut(Self::Item) -> bool, Self: Sized + ExactSizeIterator + DoubleEndedIterator, { unimplemented!() }

  /// An iterator adapter which, like fold, holds internal state, but unlike fold, produces a new iterator.
  pub fn scan(self, initial_state: St, f: F) -> Scan<Self, St, F> ⓘwhere Self: Sized, F: FnMut(&mut St, Self::Item) -> Option<B>, { unimplemented!() }

  /// Returns the bounds on the remaining length of the iterator.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Creates an iterator that skips the first n elements.
  pub fn skip(self, n: usize) -> Skip<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates an iterator that skips elements based on a predicate.
  pub fn skip_while(self, predicate: P) -> SkipWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Creates an iterator starting at the same point, but stepping by the given amount at each iteration.
  pub fn step_by(self, step: usize) -> StepBy<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Sums the elements of an iterator.
  pub fn sum(self) -> Swhere Self: Sized, S: Sum<Self::Item>, { unimplemented!() }

  /// Creates an iterator that yields the first n elements, or fewer if the underlying iterator ends sooner.
  pub fn take(self, n: usize) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates an iterator that yields elements based on a predicate.
  pub fn take_while(self, predicate: P) -> TakeWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Fallibly transforms an iterator into a collection, short circuiting if a failure is encountered.
  pub fn try_collect( &mut self, ) -> <<Self::Item as Try>::Residual as Residual<B>>::TryTypewhere Self: Sized, Self::Item: Try, <Self::Item as Try>::Residual: Residual<B>, B: FromIterator<<Self::Item as Try>::Output>, { unimplemented!() }

  /// Applies function to the elements of iterator and returns the first true result or the first error.
  pub fn try_find( &mut self, f: impl FnMut(&Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<Self::Item>>>::TryTypewhere Self: Sized, R: Try<Output = bool>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// An iterator method that applies a function as long as it returns successfully, producing a single, final value.
  pub fn try_fold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

  /// An iterator method that applies a fallible function to each item in the iterator, stopping at the first error and returning that error.
  pub fn try_for_each(&mut self, f: F) -> Rwhere Self: Sized, F: FnMut(Self::Item) -> R, R: Try<Output = ()>, { unimplemented!() }

  /// Reduces the elements to a single one by repeatedly applying a reducing operation. If the closure returns a failure, the failure is propagated back to the caller immediately.
  pub fn try_reduce( &mut self, f: impl FnMut(Self::Item, Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<<R as Try>::Output>>>::TryTypewhere Self: Sized, R: Try<Output = Self::Item>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// Converts an iterator of pairs into a pair of containers.
  pub fn unzip(self) -> (FromA, FromB)where FromA: Default + Extend<A>, FromB: Default + Extend<B>, Self: Sized + Iterator<Item = (A, B)>, { unimplemented!() }

  /// ‘Zips up’ two iterators into a single iterator of pairs.
  pub fn zip(self, other: U) -> Zip<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator, { unimplemented!() }

}
