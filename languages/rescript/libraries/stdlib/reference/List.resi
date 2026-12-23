/** Use `List` from the ReScript standard library. */
module List: {

  /** `length(list)` returns the length of `list`. */
  let length: (list<'a>) => int

  /** `size(list)`. See [`length`](#length) */
  let size: (list<'a>) => int

  /** `head(list)` returns `Some(value)` where `value` is the first element in the list, or `None` if `list` is an empty list. */
  let head: (list<'a>) => option<'a>

  /** `headOrThrow(list)` same as [`head`](#head). */
  let headOrThrow: (list<'a>) => 'a

  /** `tail(list)` returns `None` if `list` is empty, otherwise it returns `Some(tail)` where `tail` is everything except the first element of `list`. */
  let tail: (list<'a>) => option<list<'a>>

  /** `tailOrThrow(list)` same as [`tail`](#tail). */
  let tailOrThrow: (list<'a>) => list<'a>

  /** `add(list, value)` adds a `value` to the beginning of list `list`. */
  let add: (list<'a>, 'a) => list<'a>

  /** `get(list, index)` return the `index` element in `list`, or `None` if `index` is larger than the length of list `list`. */
  let get: (list<'a>, int) => option<'a>

  /** `getOrThrow(list, index)` same as [`get`](#get). */
  let getOrThrow: (list<'a>, int) => 'a

  /** `make(length, value)` returns a list of length `length` with each element filled with `value`. Returns an empty list if `value` is negative. */
  let make: (~length: int, 'a) => list<'a>

  /** `fromInitializer(length, f)` return a list of length `length` with element initialized with `f`. Returns an empty list if `length` is negative. */
  let fromInitializer: (~length: int, int => 'a) => list<'a>

  /** `shuffle(list)` returns a new list in random order. */
  let shuffle: (list<'a>) => list<'a>

  /** `drop(list, value)` return a new list, dropping the first `value` element. Returns `None` if `list` has fewer than `value` elements. */
  let drop: (list<'a>, int) => option<list<'a>>

  /** `take(list, value)` returns a list with the first `value` elements from `list`, or `None` if `list` has fewer than `value` elements. */
  let take: (list<'a>, int) => option<list<'a>>

  /** `splitAt(list, n)` split the list `list` at `n`. Returns `None` when the length of `list` is less than `n`. */
  let splitAt: (list<'a>, int) => option<(list<'a>, list<'a>)>

  /** `concat(list1, list2)` returns the list obtained by adding `list2` after `list1`. */
  let concat: (list<'a>, list<'a>) => list<'a>

  /** `concatMany(arr)` returns the list obtained by concatenating all the lists in array `arr`, in order. */
  let concatMany: (array<list<'a>>) => list<'a>

  /** `reverseConcat(list1, list2)` is equivalent to writing: `concat(reverse(list1, list2)` */
  let reverseConcat: (list<'a>, list<'a>) => list<'a>

  /** `flat(list)` return the list obtained by concatenating all the lists in `list`, in order. */
  let flat: (list<list<'a>>) => list<'a>

  /** `map(list, f)` returns a new list with `f` applied to each element of `list`. */
  let map: (list<'a>, 'a => 'b) => list<'b>

  /** `zip(list1, list2)` returns a list of pairs from the two lists with the length of the shorter list. */
  let zip: (list<'a>, list<'b>) => list<('a, 'b)>

  /** `zipBy(list1, list2, f)`. See [`zip`](#zip) */
  let zipBy: (list<'a>, list<'b>, ('a, 'b) => 'c) => list<'c>

  /** `mapWithIndex(list, f)` applies `f` to each element of `list`. Function `f` takes two arguments: the index starting from 0 and the element from `list`, in that order. */
  let mapWithIndex: (list<'a>, ('a, int) => 'b) => list<'b>

  /** `fromArray(arr)` converts the given array `arr` to a list. */
  let fromArray: (array<'a>) => list<'a>

  /** `toArray(list)` converts the given list `list` to an array. */
  let toArray: (list<'a>) => array<'a>

  /** `reverse(list)` returns a new list whose elements are those of `list` in reversed order. */
  let reverse: (list<'a>) => list<'a>

  /** `mapReverse(list, f)` is equivalent to `map` function. */
  let mapReverse: (list<'a>, 'a => 'b) => list<'b>

  /** `forEach(list, f)` call `f` on each element of `list` from the beginning to end. `f` returns `unit`, so no new array is created. Use `forEach` when you are primarily concerned with repetitively creating side effects. */
  let forEach: (list<'a>, 'a => unit) => unit

  /** `forEachWithIndex(list, f, index)` call `f` on each element of `list` from beginning to end. Function `f` takes two arguments: the `index` starting from 0 and the element from `list`. `f` returns `unit`. */
  let forEachWithIndex: (list<'a>, ('a, int) => unit) => unit

  /** `reduce(list, initialValue, f)` applies `f` to each element of `list` from beginning to end. Function `f` has two parameters: the item from the list and an "accumulator", which starts with a value of `initialValue`. `reduce` returns the final value of the accumulator. */
  let reduce: (list<'a>, 'b, ('b, 'a) => 'b) => 'b

  /** `reduceWithIndex(list, initialValue, f)` applies `f` to each element of `list` from beginning to end. Function `f` has three parameters: the item from the list and an "accumulator", which starts with a value of `initialValue` and the index of each element. `reduceWithIndex` returns the final value of the accumulator. */
  let reduceWithIndex: (list<'a>, 'b, ('b, 'a, int) => 'b) => 'b

  /** `reduceReverse(list, initialValue, f)` works like `reduce`, except that function `f` is applied to each item of `list` from the last back to the first. */
  let reduceReverse: (list<'a>, 'b, ('b, 'a) => 'b) => 'b

  /** `mapReverse2(list1, list2, f)` is equivalent to `List.zipBy(list1, list2, f)->List.reverse`. */
  let mapReverse2: (list<'a>, list<'b>, ('a, 'b) => 'c) => list<'c>

  /** `forEach2(list1, list2, f)` is similar to `forEach`, but accepts two lists and stops at the length of the shorter list. */
  let forEach2: (list<'a>, list<'b>, ('a, 'b) => 'c) => unit

  /** `reduce2(list1, list2, initialValue, f)` applies `f` to each element of `list1` and `list2` from beginning to end. Stops with the shorter list. Function `f` has three parameters: an accumulator which starts with a value of `initialValue`, an item from `l1`, and an item from `l2`. `reduce2` returns the final value of the accumulator. */
  let reduce2: (list<'b>, list<'c>, 'a, ('a, 'b, 'c) => 'a) => 'a

  /** `reduceReverse2(list1, list2, initialValue, f)` applies `f` to each element of `list1` and `list2`from end to beginning. Stops with the shorter list. Function `f` has three parameters: an accumulator which starts with a value of `initialValue`, an item from `l1`, and an item from `l2`. `reduce2` returns the final value of the accumulator. */
  let reduceReverse2: (list<'a>, list<'b>, 'c, ('c, 'a, 'b) => 'c) => 'c

  /** `every(list, f)` returns `true` if all elements in `list` satisfy `f`, where `f` is a predicate: a function taking an element and returning a bool. */
  let every: (list<'a>, 'a => bool) => bool

  /** `some(list, f)` returns `true` if at least _one_ of the elements in `list` satisfies `f`, where `f` is a predicate: a function taking an element and returning a bool. */
  let some: (list<'a>, 'a => bool) => bool

  /** `every2(list1, list2, f)` returns `true` if predicate `f` is `true` for all pairs of elements up to the shorter length (i.e. `min(length(list1), length(list2))`) */
  let every2: (list<'a>, list<'b>, ('a, 'b) => bool) => bool

  /** `some2(list1, list2, f)` returns `true` if predicate `f` is `true` for any pair of elements up to the shorter length (i.e. `min(length(list1), length(list2))`) */
  let some2: (list<'a>, list<'b>, ('a, 'b) => bool) => bool

  /** `compareLength(list1, list2)` compare two lists solely by length. Returns `-1.` if `length(list1)` is less than `length(list2)`, `0.` if `length(list1)` equals `length(list2)`, and `1.` if `length(list1)` is greater than `length(list2)`. */
  let compareLength: (list<'a>, list<'a>) => Stdlib_Ordering.t

  /** `compare(list1, list2, f)` compare elements one by one `f`. `f` returns a negative number if `list1` is "less than" `list2`, zero if `list1` is "equal to" `list2`, a positive number if `list1` is "greater than" `list2`. */
  let compare: (list<'a>, list<'a>, ('a, 'a) => Stdlib_Ordering.t) => Stdlib_Ordering.t

  /** `equal(list1, list2, f)` check equality of `list2` and `list2` using `f` for equality on elements, where `f` is a function that returns `true` if items `x` and `y` meet some criterion for equality, `false` otherwise. equal `false` if length of `list1` and `list2` are not the same. */
  let equal: (list<'a>, list<'a>, ('a, 'a) => bool) => bool

  /** `includes(list, item)` checks whether `list` includes `item` using strict equality. */
  let includes: (list<'a>, 'a) => bool

  /** `find(list, f)` returns `Some(value)` for the first value in `list` that satisfies the predicate function `f`. Returns `None` if no element satisfies the function. */
  let find: (list<'a>, 'a => bool) => option<'a>

  /** `filter(list, f)` returns a list of all elements in `list` which satisfy the predicate function `f`. */
  let filter: (list<'a>, 'a => bool) => list<'a>

  /** `filterWithIndex(list, f)` returns a list of all elements in `list` which satisfy the predicate function `f`. */
  let filterWithIndex: (list<'a>, ('a, int) => bool) => list<'a>

  /** `filterMap(list, f)` applies `f` to each element of `list`. If `f` returns `Some(value)`, then `value` is _kept_ in the resulting list. If `f` returns `None`, the element is _not_ retained in the result. */
  let filterMap: (list<'a>, 'a => option<'b>) => list<'b>

  /** `partition(list, f)` creates a pair of lists; the first list consists of all elements of `list` that satisfy the predicate function `f`, the second list consists of all elements of `list` that _do not_ satisfy `f`. */
  let partition: (list<'a>, 'a => bool) => (list<'a>, list<'a>)

  /** `unzip(list)` takes a list of pairs and creates a pair of lists. The first list contains all the first items of the pairs, the second list contains all the second items. */
  let unzip: (list<('a, 'b)>) => (list<'a>, list<'b>)

  /** `sort(list, f)` returns a sorted list. */
  let sort: (list<'a>, ('a, 'a) => Stdlib_Ordering.t) => list<'a>

  /** `ignore(list)` ignores the provided list and returns unit. */
  let ignore: (list<'a>) => unit

}
