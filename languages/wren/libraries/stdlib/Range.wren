// A range defines a bounded range of values from a starting point to a possibly exclusive endpoint. Here is a friendly introduction.
class Range is Sequence {
  // The starting point of the range. A range may be backwards, so this can be greater than [to].
  from {}

  // The endpoint of the range. If the range is inclusive, this value is included, otherwise it is not.
  to {}

  // The minimum bound of the range. Returns either `from`, or `to`, whichever is lower.
  min {}

  // The maximum bound of the range. Returns either `from`, or `to`, whichever is greater.
  max {}

  // Whether or not the range includes `to`. (`from` is always included.)
  isInclusive {}

  // Iterates over the range. Starts at `from` and increments by one towards `to` until the endpoint is reached.
  iterate(iterator) {}

  // Iterates over the range. Starts at `from` and increments by one towards `to` until the endpoint is reached.
  iteratorValue(iterator) {}
}
