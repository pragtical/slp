/** Use `Array` from the ReScript standard library. */
module Array: {

  /** `asIterable(array)` views `array` as an `Iterable.t`. */
  let asIterable: (array<'a>) => Stdlib_Iterable.t<'a>

  /** `fromIterable(iterable)` creates an array from the provided `iterable` */
  let fromIterable: (Stdlib_Iterable.t<'a>) => array<'a>

  /** `fromArrayLike(source)` converts an array-like value (anything with indexed items and a `length`) into a regular array. */
  let fromArrayLike: (arrayLike<'a>) => array<'a>

  /** `fromArrayLikeWithMap(source, map)` converts an array-like value into an array and applies `map` to every element. */
  let fromArrayLikeWithMap: (arrayLike<'a>, 'a => 'b) => array<'b>

  /** `fromString(str)` creates an array of each character as a separate string from the provided `str`. */
  let fromString: (string) => array<string>

  /** `make(~length, init)` creates an array of length `length` initialized with the value of `init`. */
  let make: (~length: int, 'a) => array<'a>

  /** `fromInitializer(~length, f)` */
  let fromInitializer: (~length: int, int => 'a) => array<'a>

  /** `equal(left, right, predicate)` checks if the two arrays contain the same elements according to the equality `predicate`. */
  let equal: (array<'a>, array<'a>, ('a, 'a) => bool) => bool

  /** `compare(left, right, comparator)` compares two arrays element by element using `comparator` and returns an `Ordering`. */
  let compare: (array<'a>, array<'a>, ('a, 'a) => Stdlib_Ordering.t) => Stdlib_Ordering.t

  /** `isArray(value)` returns `true` when `value` is a JavaScript array and `false` otherwise. */
  let isArray: ('a) => bool

  /** `length(array)` returns the length of (i.e. number of items in) the array. */
  let length: (array<'a>) => int

  /** `isEmpty(array)` returns `true` if the array is empty (has length 0), `false` otherwise. */
  let isEmpty: (array<'a>) => bool

  /** `copyWithin(array, ~target, ~start, ~end)` copies starting at element `start` in the given array up to but not including `end` to the designated `target` position, returning the resulting array. */
  let copyWithin: (array<'a>, ~target: int, ~start: int, ~end: int=?) => array<'a>

  /** `fill(array, value, ~start, ~end)` fills `array` with `value` from `start` to `end`. */
  let fill: (array<'a>, 'a, ~start: int=?, ~end: int=?) => unit

  /** `pop(array)` removes the last item from `array` and returns it. */
  let pop: (array<'a>) => option<'a>

  /** `push(array, item)` appends `item` to the end of `array`. */
  let push: (array<'a>, 'a) => unit

  /** `pushMany(array, itemsArray)` appends many new items to the end of the array. */
  let pushMany: (array<'a>, array<'a>) => unit

  /** `reverse(array)` reverses the order of the items in `array`. */
  let reverse: (array<'a>) => unit

  /** `shift(array)` removes the first item in the array, and returns it. */
  let shift: (array<'a>) => option<'a>

  /** `toSorted(array, comparator)` returns a new, sorted array from `array`, using the `comparator` function. */
  let toSorted: (array<'a>, ('a, 'a) => Stdlib_Ordering.t) => array<'a>

  /** `sort(array, comparator)` sorts `array` in-place using the `comparator` function. */
  let sort: (array<'a>, ('a, 'a) => Stdlib_Ordering.t) => unit

  /** `splice(array, ~start, ~remove, ~insert)` removes `remove` items starting at `start` and inserts the values from `insert`. */
  let splice: (array<'a>, ~start: int, ~remove: int, ~insert: array<'a>) => unit

  /** `toSpliced(array, ~start, ~remove, ~insert)` returns a new array with the same edits that `splice` would perform, leaving the original unchanged. */
  let toSpliced: (array<'a>, ~start: int, ~remove: int, ~insert: array<'a>) => array<'a> =

  /** `removeInPlace(array, index)` removes the item at the specified `index` from `array`. */
  let removeInPlace: (array<'a>, int, @as(1) _) => unit

  /** `with(array, index, value)` returns a copy of `array` where the element at `index` is replaced with `value`. */
  let with: (array<'a>, int, 'a) => array<'a>

  /** `unshift(array, item)` inserts a new item at the start of the array. */
  let unshift: (array<'a>, 'a) => unit

  /** `unshiftMany(array, itemsArray)` inserts many new items to the start of the array. */
  let unshiftMany: (array<'a>, array<'a>) => unit

  /** `concat(array1, array2)` concatenates the two arrays, creating a new array. */
  let concat: (array<'a>, array<'a>) => array<'a>

  /** `concatMany(array1, arrays)` concatenates array1 with several other arrays, creating a new array. */
  let concatMany: (array<'a>, array<array<'a>>) => array<'a>

  /** `concatAll(arrays)` concatenates all arrays in `arrays`, creating a new array. */
  let concatAll: (array<array<'a>>) => array<'a>

  /** `flat(arrays)` concatenates an array of arrays into a single array. */
  let flat: (array<array<'a>>) => array<'a>

  /** `includes(array, item)` checks whether `array` includes `item` using [SameValueZero equality](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Equality_comparisons_and_sameness#same-value-zero_equality). */
  let includes: (array<'a>, 'a) => bool

  /** `indexOf(array, item, ~from)` returns the index of the provided `item` in `array`, starting the search at `from`. Uses [strict check for equality](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/Strict_equality) when comparing items. */
  let indexOf: (array<'a>, 'a, ~from: int=?) => int

  /** `indexOfOpt(array, item)` returns an option of the index of the provided `item` in `array`. Uses [strict check for equality](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/Strict_equality) when comparing items. */
  let indexOfOpt: (array<'a>, 'a) => option<int>

  /** `join(array, separator)` produces a string where all items of `array` are printed, separated by `separator`. Array items must be strings, to join number or other arrays, use `joinUnsafe`. Under the hood this will run JavaScript's `toString` on all the array items. */
  let join: (array<string>, string) => string

  /** `joinUnsafe(array, separator)` produces a string where all items of `array` are printed, separated by `separator`. Under the hood this will run JavaScript's `toString` on all the array items. */
  let joinUnsafe: (array<'a>, string) => string

  /** `lastIndexOf(array, item, ~from)` returns the last index of the provided `item` in `array`, searching backwards from `from`. Uses [strict check for equality](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/Strict_equality) when comparing items. */
  let lastIndexOf: (array<'a>, 'a, ~from: int=?) => int

  /** Find the final index of a matching element. Return `None` if the array contains no match. */
  let lastIndexOfOpt: (array<'a>, 'a) => option<int>

  /** `slice(array, ~start, ~end)` creates a new array of items copied from `array` from `start` until (but not including) `end`. */
  let slice: (array<'a>, ~start: int=?, ~end: int=?) => array<'a>

  /** `copy(array)` makes a copy of the array with the items in it, but does not make copies of the items themselves. */
  let copy: (array<'a>) => array<'a>

  /** `toString(array)` stringifies `array` by running `toString` on all of the array elements and joining them with ",". */
  let toString: (array<'a>) => string

  /** `toLocaleString(array)` converts each element to a locale-aware string and joins them with commas. */
  let toLocaleString: (array<'a>) => string

  /** `every(array, predicate)` returns true if `predicate` returns true for all items in `array`. */
  let every: (array<'a>, 'a => bool) => bool

  /** `everyWithIndex(array, checker)` returns true if all items in `array` returns true when running the provided `checker` function. */
  let everyWithIndex: (array<'a>, ('a, int) => bool) => bool

  /** `filter(array, checker)` returns a new array containing all elements from `array` for which the provided `checker` function returns true. */
  let filter: (array<'a>, 'a => bool) => array<'a>

  /** `filterWithIndex(array, checker)` returns a new array containing all elements from `array` for which the provided `checker` function returns true. */
  let filterWithIndex: (array<'a>, ('a, int) => bool) => array<'a>

  /** `find(array, checker)` returns the first element of `array` where the provided `checker` function returns true. */
  let find: (array<'a>, 'a => bool) => option<'a>

  /** `findWithIndex(array, checker)` returns the first element of `array` where the provided `checker` function returns true. */
  let findWithIndex: (array<'a>, ('a, int) => bool) => option<'a>

  /** `findLast(array, checker)` returns the last element of `array` where the provided `checker` function returns true. */
  let findLast: (array<'a>, 'a => bool) => option<'a>

  /** `findLastWithIndex(array, checker)` returns the last element of `array` where the provided `checker` function returns true. */
  let findLastWithIndex: (array<'a>, ('a, int) => bool) => option<'a>

  /** `findIndex(array, checker)` returns the index of the first element of `array` where the provided `checker` function returns true. */
  let findIndex: (array<'a>, 'a => bool) => int

  /** `findIndexWithIndex(array, checker)` returns the index of the first element of `array` where the provided `checker` function returns true. */
  let findIndexWithIndex: (array<'a>, ('a, int) => bool) => int

  /** `findLastIndex(array, checker)` returns the index of the last element of `array` where the provided `checker` function returns true. */
  let findLastIndex: (array<'a>, 'a => bool) => int

  /** `findLastIndexWithIndex(array, checker)` returns the index of the last element of `array` where the provided `checker` function returns true. */
  let findLastIndexWithIndex: (array<'a>, ('a, int) => bool) => int

  /** `forEach(array, fn)` runs the provided `fn` on every element of `array`. */
  let forEach: (array<'a>, 'a => unit) => unit

  /** `forEachWithIndex(array, fn)` runs the provided `fn` on every element of `array`. */
  let forEachWithIndex: (array<'a>, ('a, int) => unit) => unit

  /** `map(array, fn)` returns a new array with all elements from `array`, each element transformed using the provided `fn`. */
  let map: (array<'a>, 'a => 'b) => array<'b>

  /** `mapWithIndex(array, fn)` returns a new array with all elements from `array`, each element transformed using the provided `fn`. */
  let mapWithIndex: (array<'a>, ('a, int) => 'b) => array<'b>

  /** `reduce(xs, init, fn)` */
  let reduce: (array<'a>, 'b, ('b, 'a) => 'b) => 'b

  /** `reduceWithIndex(x, init, fn)` */
  let reduceWithIndex: (array<'a>, 'b, ('b, 'a, int) => 'b) => 'b

  /** `reduceRight(xs, init, fn)` */
  let reduceRight: (array<'a>, 'b, ('b, 'a) => 'b) => 'b

  /** `reduceRightWithIndex(xs, init, fn)` */
  let reduceRightWithIndex: (array<'a>, 'b, ('b, 'a, int) => 'b) => 'b

  /** `some(array, predicate)` returns true if `predicate` returns true for any element in `array`. */
  let some: (array<'a>, 'a => bool) => bool

  /** `someWithIndex(array, checker)` returns true if running the provided `checker` function on any element in `array` returns true. */
  let someWithIndex: (array<'a>, ('a, int) => bool) => bool

  /** `get(array, index)` returns the element at `index` of `array`. */
  let get: (array<'a>, int) => option<'a>

  /** `set(array, index, item)` sets the provided `item` at `index` of `array`. */
  let set: (array<'a>, int, 'a) => unit

  /** `getSymbol(array, key)` retrieves the value stored under the symbol `key`, if present. */
  let getSymbol: (array<'a>, Stdlib_Symbol.t) => option<'b>

  /** `getSymbolUnsafe(array, key)` retrieves the value stored under the symbol `key` without any safety checks. */
  let getSymbolUnsafe: (array<'a>, Stdlib_Symbol.t) => 'b

  /** `setSymbol(array, key, value)` stores `value` under the symbol `key` on `array`. */
  let setSymbol: (array<'a>, Stdlib_Symbol.t, 'b) => unit

  /** `getUnsafe(array, index)` returns the element at `index` of `array`. */
  let getUnsafe: (array<'a>, int) => 'a

  /** `setUnsafe(array, index, item)` sets the provided `item` at `index` of `array`. */
  let setUnsafe: (array<'a>, int, 'a) => unit

  /** `findIndexOpt(array, checker)` returns the index of the first element of `array` where the provided `checker` function returns true. */
  let findIndexOpt: (array<'a>, 'a => bool) => option<int>

  /** `findIndexOpt(array, checker)` returns the index of the last element of `array` where the provided `checker` function returns true. */
  let findLastIndexOpt: (array<'a>, 'a => bool) => option<int>

  /** `toReversed(array)` creates a new array with all items from `array` in reversed order. */
  let toReversed: (array<'a>) => array<'a>

  /** `filterMap(array, fn)` */
  let filterMap: (array<'a>, 'a => option<'b>) => array<'b>

  /** `filterMapWithIndex(array, fn)` */
  let filterMapWithIndex: (array<'a>, ('a, int) => option<'b>) => array<'b>

  /** `keepSome(arr)` */
  let keepSome: (array<option<'a>>) => array<'a>

  /** `toShuffled(array)` returns a new array with all items in `array` in a random order. */
  let toShuffled: (array<'a>) => array<'a>

  /** `shuffle(array)` randomizes the position of all items in `array`. */
  let shuffle: (array<'a>) => unit

  /** `flatMap(array, mapper)` returns a new array concatenating the arrays returned from running `mapper` on all items in `array`. */
  let flatMap: (array<'a>, 'a => array<'b>) => array<'b>

  /** `flatMapWithIndex(array, mapper)` returns a new array concatenating the arrays returned from running `mapper` on all items in `array`. */
  let flatMapWithIndex: (array<'a>, ('a, int) => array<'b>) => array<'b>

  /** `findMap(arr, fn)` */
  let findMap: (array<'a>, 'a => option<'b>) => option<'b>

  /** `zip(a, b)` create an array of pairs from corresponding elements of a and b. Stop with the shorter array. */
  let zip: (t<'a>, array<'b>) => array<('a, 'b)>

  /** `zipBy(xs, ys, f)` create an array by applying `f` to corresponding elements of `xs` and `ys`. Stops with shorter array. */
  let zipBy: (t<'a>, array<'b>, ('a, 'b) => 'c) => array<'c>

  /** `partition(f, a)` split array into tuple of two arrays based on predicate `f`; first of tuple where predicate cause true, second where predicate cause false */
  let partition: (t<'a>, 'a => bool) => (t<'a>, t<'a>)

  /** `unzip(a)` takes an array of pairs and creates a pair of arrays. The first array contains all the first items of the pairs; the second array contains all the second items. */
  let unzip: (array<('a, 'b)>) => (t<'a>, array<'b>)

  /** `at(array, index)` */
  let at: (array<'a>, int) => option<'a>

  /** `last(array)` returns the last element of `array`. */
  let last: (array<'a>) => option<'a>

  /** `ignore(array)` ignores the provided array and returns unit. */
  let ignore: (array<'a>) => unit

  /** `entries(array)` returns a new array iterator object that contains the key/value pairs for each index in the array. */
  let entries: (array<'a>) => Stdlib_IteratorObject.t<(int, 'a), unit, unknown>

  /** `values(array)` returns a new array iterator object that contains the values for each index in the array. */
  let values: (array<'a>) => Stdlib_IteratorObject.t<'a, unit, unknown>

}
