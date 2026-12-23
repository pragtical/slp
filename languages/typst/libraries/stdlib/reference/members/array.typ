/// Typst operations available through `array.`.
#let array = (

  /// The number of values in the array.
  #let len() = int

  /// Returns the first item in the array. May be used on the left-hand side of an assignment. Returns the default value if the array is empty or fails with an error if no default value was specified.
  #let first(default: default) = value

  /// Returns the last item in the array. May be used on the left-hand side of an assignment. Returns the default value if the array is empty or fails with an error if no default value was specified.
  #let last(default: default) = value

  /// Returns the item at the specified index in the array. May be used on the left-hand side of an assignment. Returns the default value if the index is out of bounds or fails with an error if no default value was specified.
  #let at(index, default: default) = value

  /// Adds a value to the end of the array.
  #let push(value) = none

  /// Removes the last item from the array and returns it. Fails with an error if the array is empty.
  #let pop() = value

  /// Inserts a value into the array at the specified index, shifting all subsequent elements to the right. Fails with an error if the index is out of bounds.
  #let insert(index, value) = value

  /// Removes the value at the specified index from the array and return it.
  #let remove(index, default: default) = value

  /// Extracts a subslice of the array. Fails with an error if the start or end index is out of bounds.
  #let slice(start, end, count: count) = array

  /// Whether the array contains the specified value.
  #let contains(value) = bool

  /// Searches for an item for which the given function returns `{true}` and returns the first match or `{none}` if there is no match.
  #let find(searcher) = value

  /// Searches for an item for which the given function returns `{true}` and returns the index of the first match or `{none}` if there is no match.
  #let position(searcher) = value

  /// Create an array consisting of a sequence of numbers.
  /// ```typst
  /// #range(5) \
  /// #range(2, 5) \
  /// #range(20, step: 4) \
  /// #range(21, step: 4) \
  /// #range(5, 2, step: -1)
  /// ```
  #let range(start, end, inclusive: inclusive, step: step) = array

  /// Produces a new array with only the items from the original one for which the given function returns `{true}`.
  #let filter(test) = array

  /// Produces a new array in which all items from the original one were transformed with the given function.
  #let map(mapper) = array

  /// Returns a new array with the values alongside their indices.
  /// ```typst
  /// #for (i, value) in ("A", "B", "C").enumerate() {
  /// [#i: #value \ ]
  /// }
  ///
  /// #("A", "B", "C").enumerate(start: 1)
  /// ```
  #let enumerate(start: start) = array

  /// Zips the array with other arrays.
  #let zip(exact: exact, ..others) = array

  /// Folds all items into a single value using an accumulator function.
  /// ```typst
  /// #let array = (1, 2, 3, 4)
  /// #array.fold(0, (acc, x) => acc + x)
  /// ```
  #let fold(init, folder) = value

  /// Sums all items (works for all types that can be added).
  #let sum(default: default) = value

  /// Calculates the product of all items (works for all types that can be multiplied).
  #let product(default: default) = value

  /// Whether the given function returns `{true}` for any item in the array.
  #let any(test) = bool

  /// Whether the given function returns `{true}` for all items in the array.
  #let all(test) = bool

  /// Combine all nested arrays into a single flat one.
  #let flatten() = array

  /// Return a new array with the same items, but in reverse order.
  #let rev() = array

  /// Split the array at occurrences of the specified value.
  /// ```typst
  /// #(1, 1, 2, 3, 2, 4, 5).split(2)
  /// ```
  #let split(at) = array

  /// Combine all items in the array into one.
  #let join(separator, last: last, default: default) = value

  /// Returns an array with a copy of the separator value placed between adjacent elements.
  /// ```typst
  /// #("A", "B", "C").intersperse("-")
  /// ```
  #let intersperse(separator) = array

  /// Splits an array into non-overlapping chunks, starting at the beginning, ending with a single remainder chunk.
  /// ```typst
  /// #let array = (1, 2, 3, 4, 5, 6, 7, 8)
  /// #array.chunks(3) \
  /// #array.chunks(3, exact: true)
  /// ```
  #let chunks(chunk-size, exact: exact) = array

  /// Returns sliding windows of `window-size` elements over an array.
  /// ```typst
  /// #let array = (1, 2, 3, 4, 5, 6, 7, 8)
  /// #array.windows(5)
  /// ```
  #let windows(window-size) = array

  /// Return a sorted version of this array, optionally by a given key function. The sorting algorithm used is stable.
  /// ```typst
  /// #let array = (
  /// (a: 2, b: 4),
  /// (a: 1, b: 5),
  /// (a: 2, b: 3),
  /// )
  /// #array.sorted(key: it => (it.a, it.b))
  /// ```
  #let sorted(key: key, by: by) = array

  /// Deduplicates all items in the array.
  /// ```typst
  /// #(3, 3, 1, 2, 3).dedup()
  /// ```
  #let dedup(key: key) = array

  /// Converts an array of pairs into a dictionary. The first value of each pair is the key, the second the value.
  /// ```typst
  /// #(
  /// ("apples", 2),
  /// ("peaches", 3),
  /// ("apples", 5),
  /// ).to-dict()
  /// ```
  #let to-dict() = dictionary

  /// Reduces the elements to a single one, by repeatedly applying a reducing operation.
  /// ```typst
  /// #let array = (2, 1, 4, 3)
  /// #array.reduce((acc, x) => calc.max(acc, x))
  /// ```
  #let reduce(reducer) = value

)
