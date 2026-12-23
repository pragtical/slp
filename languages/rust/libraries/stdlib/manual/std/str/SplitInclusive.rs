use std::str::SplitInclusive;

/// An iterator over the substrings of a string, terminated by a substring matching to a predicate function Unlike Split, it contains the matched part as a terminator of the subslice.
impl SplitInclusive {

  /// Use `std::str::SplitInclusive::advance_back_by(&mut self, n: usize)` to obtain `Result<(), NonZero<usize>>`.
  pub fn advance_back_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Use `std::str::SplitInclusive::advance_by(&mut self, n: usize)` to obtain `Result<(), NonZero<usize>>`.
  pub fn advance_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Use `std::str::SplitInclusive::all(&mut self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> bool,`.
  pub fn all(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::any(&mut self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> bool,`.
  pub fn any(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::array_chunks(self)` to obtain `ArrayChunks<Self, N> ⓘwhere Self: Sized,`.
  pub fn array_chunks(self) -> ArrayChunks<Self, N> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::str::SplitInclusive::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::str::SplitInclusive::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::chain(self, other: U)` to obtain `Chain<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator<Item = Self::Item>,`.
  pub fn chain(self, other: U) -> Chain<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator<Item = Self::Item>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::clone(&self)` to obtain `SplitInclusive<'a, P> ⓘ`.
  pub fn clone(&self) -> SplitInclusive<'a, P> ⓘ { unimplemented!() }

  /// Use `std::str::SplitInclusive::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::str::SplitInclusive::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::str::SplitInclusive::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::str::SplitInclusive::cloned(self)` to obtain `Cloned<Self> ⓘwhere T: Clone + 'a, Self: Sized + Iterator<Item = &'a T>,`.
  pub fn cloned(self) -> Cloned<Self> ⓘwhere T: Clone + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::cmp(self, other: I)` to obtain `Orderingwhere I: IntoIterator<Item = Self::Item>, Self::Item: Ord, Self: Sized,`.
  pub fn cmp(self, other: I) -> Orderingwhere I: IntoIterator<Item = Self::Item>, Self::Item: Ord, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::cmp_by(self, other: I, cmp: F)` to obtain `Orderingwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Ordering,`.
  pub fn cmp_by(self, other: I, cmp: F) -> Orderingwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Ordering, { unimplemented!() }

  /// Use `std::str::SplitInclusive::collect(self)` to obtain `Bwhere B: FromIterator<Self::Item>, Self: Sized,`.
  pub fn collect(self) -> Bwhere B: FromIterator<Self::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::collect_into(self, collection: &mut E)` to obtain `&mut Ewhere E: Extend<Self::Item>, Self: Sized,`.
  pub fn collect_into(self, collection: &mut E) -> &mut Ewhere E: Extend<Self::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::copied(self)` to obtain `Copied<Self> ⓘwhere T: Copy + 'a, Self: Sized + Iterator<Item = &'a T>,`.
  pub fn copied(self) -> Copied<Self> ⓘwhere T: Copy + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::count(self)` to obtain `usizewhere Self: Sized,`.
  pub fn count(self) -> usizewhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::cycle(self)` to obtain `Cycle<Self> ⓘwhere Self: Sized + Clone,`.
  pub fn cycle(self) -> Cycle<Self> ⓘwhere Self: Sized + Clone, { unimplemented!() }

  /// Use `std::str::SplitInclusive::enumerate(self)` to obtain `Enumerate<Self> ⓘwhere Self: Sized,`.
  pub fn enumerate(self) -> Enumerate<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::eq(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn eq(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::eq_by(self, other: I, eq: F)` to obtain `boolwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> bool,`.
  pub fn eq_by(self, other: I, eq: F) -> boolwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::filter(self, predicate: P)` to obtain `Filter<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn filter(self, predicate: P) -> Filter<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::filter_map(self, f: F)` to obtain `FilterMap<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> Option<B>,`.
  pub fn filter_map(self, f: F) -> FilterMap<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::find(&mut self, predicate: P)` to obtain `Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn find(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::find_map(&mut self, f: F)` to obtain `Option<B>where Self: Sized, F: FnMut(Self::Item) -> Option<B>,`.
  pub fn find_map(&mut self, f: F) -> Option<B>where Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::flat_map(self, f: F)` to obtain `FlatMap<Self, U, F> ⓘwhere Self: Sized, U: IntoIterator, F: FnMut(Self::Item) -> U,`.
  pub fn flat_map(self, f: F) -> FlatMap<Self, U, F> ⓘwhere Self: Sized, U: IntoIterator, F: FnMut(Self::Item) -> U, { unimplemented!() }

  /// Use `std::str::SplitInclusive::flatten(self)` to obtain `Flatten<Self> ⓘwhere Self: Sized, Self::Item: IntoIterator,`.
  pub fn flatten(self) -> Flatten<Self> ⓘwhere Self: Sized, Self::Item: IntoIterator, { unimplemented!() }

  /// Use `std::str::SplitInclusive::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::str::SplitInclusive::fold(self, init: B, f: F)` to obtain `Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B,`.
  pub fn fold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// Use `std::str::SplitInclusive::for_each(self, f: F)` to obtain `()`.
  pub fn for_each(self, f: F) -> () { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::str::SplitInclusive::fuse(self)` to obtain `Fuse<Self> ⓘwhere Self: Sized,`.
  pub fn fuse(self) -> Fuse<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::ge(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn ge(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::gt(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn gt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::inspect(self, f: F)` to obtain `Inspect<Self, F> ⓘwhere Self: Sized, F: FnMut(&Self::Item),`.
  pub fn inspect(self, f: F) -> Inspect<Self, F> ⓘwhere Self: Sized, F: FnMut(&Self::Item), { unimplemented!() }

  /// Use `std::str::SplitInclusive::intersperse(self, separator: Self::Item)` to obtain `Intersperse<Self> ⓘwhere Self: Sized, Self::Item: Clone,`.
  pub fn intersperse(self, separator: Self::Item) -> Intersperse<Self> ⓘwhere Self: Sized, Self::Item: Clone, { unimplemented!() }

  /// Use `std::str::SplitInclusive::intersperse_with(self, separator: G)` to obtain `IntersperseWith<Self, G> ⓘwhere Self: Sized, G: FnMut() -> Self::Item,`.
  pub fn intersperse_with(self, separator: G) -> IntersperseWith<Self, G> ⓘwhere Self: Sized, G: FnMut() -> Self::Item, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::str::SplitInclusive::into_iter(self)` to obtain `I`.
  pub fn into_iter(self) -> I { unimplemented!() }

  /// Use `std::str::SplitInclusive::is_partitioned(self, predicate: P)` to obtain `boolwhere Self: Sized, P: FnMut(Self::Item) -> bool,`.
  pub fn is_partitioned(self, predicate: P) -> boolwhere Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::is_sorted(self)` to obtain `boolwhere Self: Sized, Self::Item: PartialOrd,`.
  pub fn is_sorted(self) -> boolwhere Self: Sized, Self::Item: PartialOrd, { unimplemented!() }

  /// Use `std::str::SplitInclusive::is_sorted_by(self, compare: F)` to obtain `boolwhere Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> bool,`.
  pub fn is_sorted_by(self, compare: F) -> boolwhere Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::is_sorted_by_key(self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> K, K: PartialOrd,`.
  pub fn is_sorted_by_key(self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> K, K: PartialOrd, { unimplemented!() }

  /// Use `std::str::SplitInclusive::last(self)` to obtain `Option<Self::Item>where Self: Sized,`.
  pub fn last(self) -> Option<Self::Item>where Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::le(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn le(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::lt(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn lt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::map(self, f: F)` to obtain `Map<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> B,`.
  pub fn map(self, f: F) -> Map<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> B, { unimplemented!() }

  /// Use `std::str::SplitInclusive::map_while(self, predicate: P)` to obtain `MapWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(Self::Item) -> Option<B>,`.
  pub fn map_while(self, predicate: P) -> MapWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::map_windows(self, f: F)` to obtain `MapWindows<Self, F, N> ⓘwhere Self: Sized, F: FnMut(&[Self::Item`.
  pub fn map_windows(self, f: F) -> MapWindows<Self, F, N> ⓘwhere Self: Sized, F: FnMut(&[Self::Item { unimplemented!() }

  /// Use `std::str::SplitInclusive::max(self)` to obtain `Option<Self::Item>where Self: Sized, Self::Item: Ord,`.
  pub fn max(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Use `std::str::SplitInclusive::max_by(self, compare: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering,`.
  pub fn max_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Use `std::str::SplitInclusive::max_by_key(self, f: F)` to obtain `Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B,`.
  pub fn max_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Use `std::str::SplitInclusive::min(self)` to obtain `Option<Self::Item>where Self: Sized, Self::Item: Ord,`.
  pub fn min(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Use `std::str::SplitInclusive::min_by(self, compare: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering,`.
  pub fn min_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Use `std::str::SplitInclusive::min_by_key(self, f: F)` to obtain `Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B,`.
  pub fn min_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Use `std::str::SplitInclusive::ne(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn ne(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::next(&mut self)` to obtain `Option<&'a str>`.
  pub fn next(&mut self) -> Option<&'a str> { unimplemented!() }

  /// Use `std::str::SplitInclusive::next_back(&mut self)` to obtain `Option<&'a str>`.
  pub fn next_back(&mut self) -> Option<&'a str> { unimplemented!() }

  /// Use `std::str::SplitInclusive::next_chunk( &mut self, )` to obtain `Result<[Self::Item`.
  pub fn next_chunk( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Use `std::str::SplitInclusive::next_chunk_back( &mut self, )` to obtain `Result<[Self::Item`.
  pub fn next_chunk_back( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Use `std::str::SplitInclusive::nth(&mut self, n: usize)` to obtain `Option<Self::Item>`.
  pub fn nth(&mut self, n: usize) -> Option<Self::Item> { unimplemented!() }

  /// Use `std::str::SplitInclusive::nth_back(&mut self, n: usize)` to obtain `Option<Self::Item>`.
  pub fn nth_back(&mut self, n: usize) -> Option<Self::Item> { unimplemented!() }

  /// Use `std::str::SplitInclusive::partial_cmp(self, other: I)` to obtain `Option<Ordering>where I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn partial_cmp(self, other: I) -> Option<Ordering>where I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::partial_cmp_by(self, other: I, partial_cmp: F)` to obtain `Option<Ordering>where Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Option<Ordering>,`.
  pub fn partial_cmp_by(self, other: I, partial_cmp: F) -> Option<Ordering>where Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Option<Ordering>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::partition(self, f: F)` to obtain `(B, B)where Self: Sized, B: Default + Extend<Self::Item>, F: FnMut(&Self::Item) -> bool,`.
  pub fn partition(self, f: F) -> (B, B)where Self: Sized, B: Default + Extend<Self::Item>, F: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::partition_in_place(self, predicate: P)` to obtain `usizewhere T: 'a, Self: Sized + DoubleEndedIterator<Item = &'a mut T>, P: FnMut(&T) -> bool,`.
  pub fn partition_in_place(self, predicate: P) -> usizewhere T: 'a, Self: Sized + DoubleEndedIterator<Item = &'a mut T>, P: FnMut(&T) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::peekable(self)` to obtain `Peekable<Self> ⓘwhere Self: Sized,`.
  pub fn peekable(self) -> Peekable<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::position(&mut self, predicate: P)` to obtain `Option<usize>where Self: Sized, P: FnMut(Self::Item) -> bool,`.
  pub fn position(&mut self, predicate: P) -> Option<usize>where Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::product(self)` to obtain `Pwhere Self: Sized, P: Product<Self::Item>,`.
  pub fn product(self) -> Pwhere Self: Sized, P: Product<Self::Item>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::reduce(self, f: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(Self::Item, Self::Item) -> Self::Item,`.
  pub fn reduce(self, f: F) -> Option<Self::Item>where Self: Sized, F: FnMut(Self::Item, Self::Item) -> Self::Item, { unimplemented!() }

  /// Returns remainder of the split string.
  pub fn remainder(&self) -> Option<&'a str> { unimplemented!() }

  /// Use `std::str::SplitInclusive::rev(self)` to obtain `Rev<Self> ⓘwhere Self: Sized + DoubleEndedIterator,`.
  pub fn rev(self) -> Rev<Self> ⓘwhere Self: Sized + DoubleEndedIterator, { unimplemented!() }

  /// Use `std::str::SplitInclusive::rfind(&mut self, predicate: P)` to obtain `Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn rfind(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::rfold(self, init: B, f: F)` to obtain `Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B,`.
  pub fn rfold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// Use `std::str::SplitInclusive::rposition(&mut self, predicate: P)` to obtain `Option<usize>where P: FnMut(Self::Item) -> bool, Self: Sized + ExactSizeIterator + DoubleEndedIterator,`.
  pub fn rposition(&mut self, predicate: P) -> Option<usize>where P: FnMut(Self::Item) -> bool, Self: Sized + ExactSizeIterator + DoubleEndedIterator, { unimplemented!() }

  /// Use `std::str::SplitInclusive::scan(self, initial_state: St, f: F)` to obtain `Scan<Self, St, F> ⓘwhere Self: Sized, F: FnMut(&mut St, Self::Item) -> Option<B>,`.
  pub fn scan(self, initial_state: St, f: F) -> Scan<Self, St, F> ⓘwhere Self: Sized, F: FnMut(&mut St, Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::size_hint(&self)` to obtain `(usize, Option<usize>)`.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Use `std::str::SplitInclusive::skip(self, n: usize)` to obtain `Skip<Self> ⓘwhere Self: Sized,`.
  pub fn skip(self, n: usize) -> Skip<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::skip_while(self, predicate: P)` to obtain `SkipWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn skip_while(self, predicate: P) -> SkipWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::step_by(self, step: usize)` to obtain `StepBy<Self> ⓘwhere Self: Sized,`.
  pub fn step_by(self, step: usize) -> StepBy<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::sum(self)` to obtain `Swhere Self: Sized, S: Sum<Self::Item>,`.
  pub fn sum(self) -> Swhere Self: Sized, S: Sum<Self::Item>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::take(self, n: usize)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, n: usize) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::str::SplitInclusive::take_while(self, predicate: P)` to obtain `TakeWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn take_while(self, predicate: P) -> TakeWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::str::SplitInclusive::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_collect( &mut self, )` to obtain `<<Self::Item as Try>::Residual as Residual<B>>::TryTypewhere Self: Sized, Self::Item: Try, <Self::Item as Try>::Residual: Residual<B>, B: FromIterator<<Self::Item as Try>::Output>,`.
  pub fn try_collect( &mut self, ) -> <<Self::Item as Try>::Residual as Residual<B>>::TryTypewhere Self: Sized, Self::Item: Try, <Self::Item as Try>::Residual: Residual<B>, B: FromIterator<<Self::Item as Try>::Output>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_find( &mut self, f: impl FnMut(&Self::Item) -> R, )` to obtain `<<R as Try>::Residual as Residual<Option<Self::Item>>>::TryTypewhere Self: Sized, R: Try<Output = bool>, <R as Try>::Residual: Residual<Option<Self::Item>>,`.
  pub fn try_find( &mut self, f: impl FnMut(&Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<Self::Item>>>::TryTypewhere Self: Sized, R: Try<Output = bool>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_fold(&mut self, init: B, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>,`.
  pub fn try_fold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_for_each(&mut self, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(Self::Item) -> R, R: Try<Output = ()>,`.
  pub fn try_for_each(&mut self, f: F) -> Rwhere Self: Sized, F: FnMut(Self::Item) -> R, R: Try<Output = ()>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_reduce( &mut self, f: impl FnMut(Self::Item, Self::Item) -> R, )` to obtain `<<R as Try>::Residual as Residual<Option<<R as Try>::Output>>>::TryTypewhere Self: Sized, R: Try<Output = Self::Item>, <R as Try>::Residual: Residual<Option<Self::Item>>,`.
  pub fn try_reduce( &mut self, f: impl FnMut(Self::Item, Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<<R as Try>::Output>>>::TryTypewhere Self: Sized, R: Try<Output = Self::Item>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::try_rfold(&mut self, init: B, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>,`.
  pub fn try_rfold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::str::SplitInclusive::unzip(self)` to obtain `(FromA, FromB)where FromA: Default + Extend<A>, FromB: Default + Extend<B>, Self: Sized + Iterator<Item = (A, B)>,`.
  pub fn unzip(self) -> (FromA, FromB)where FromA: Default + Extend<A>, FromB: Default + Extend<B>, Self: Sized + Iterator<Item = (A, B)>, { unimplemented!() }

  /// Use `std::str::SplitInclusive::zip(self, other: U)` to obtain `Zip<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator,`.
  pub fn zip(self, other: U) -> Zip<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator, { unimplemented!() }

}
