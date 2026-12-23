// An abstract base class for any iterable object. Any class that implements the core iterator protocol can extend this to get a number of helpful methods.
class Sequence {
  // Tests whether all the elements in the sequence pass the `predicate`.
  // @return Bool
  all(predicate) {}

  // Tests whether any element in the sequence passes the `predicate`.
  // @return Bool
  any(predicate) {}

  // Returns whether the sequence contains any element equal to the given element.
  // @return Bool
  contains(element) {}

  // The number of elements in the sequence.
  // @return Num
  count {}

  // Returns the number of elements in the sequence that pass the `predicate`.
  // @return Num
  count(predicate) {}

  // Iterates over the sequence, passing each element to the given `function`.
  each(function) {}

  // Returns whether the sequence contains any elements.
  // @return Bool
  isEmpty {}

  // Converts every element in the sequence to a string and then joins the results together into a single string, each separated by `separator`.
  // @return String
  join(separator) {}

  // Converts every element in the sequence to a string and then joins the results together into a single string.
  // @return String
  join() {}

  // Creates a new sequence that applies the `transformation` to each element in the original sequence while it is iterated.
  // @return Sequence
  map(transformation) {}

  // Reduces the sequence down to a single value. `function` is a function that takes two arguments, the accumulator and sequence item and returns the new accumulator value. The accumulator is initialized from the first item in the sequence. Then, the function is invoked on each remaining item in the sequence, iteratively updating the accumulator.
  reduce(function) {}

  // Similar to above, but uses `seed` for the initial value of the accumulator. If the sequence is empty, returns `seed`.
  reduce(seed, function) {}

  // Creates a new sequence that skips the first `count` elements of the original sequence.
  // @return Sequence
  skip(count) {}

  // Creates a new sequence that iterates only the first `count` elements of the original sequence.
  // @return Sequence
  take(count) {}

  // Creates a [list][] containing all the elements in the sequence.
  // @return List
  toList {}

  // Creates a new sequence containing only the elements from the original sequence that pass the `predicate`.
  // @return Sequence
  where(predicate) {}
}
