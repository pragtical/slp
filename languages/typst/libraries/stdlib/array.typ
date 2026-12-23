/// Ordered collection of values. A one-item array needs a trailing comma, as in `(42,)`.
#let array = (
  /// Return the number of elements. The final valid zero-based index of a nonempty sequence
  /// is one less than its length.
  #let len() = int
  /// Read the endpoint without removing it. Handle an empty collection before requiring a
  /// value.
  #let first() = value
  /// Read the endpoint without removing it. Handle an empty collection before requiring a
  /// value.
  #let last() = value

  /// Read an item at a zero-based index. Negative indices count backward from the end.
  #let at(index: int) = value
  /// Apply the supplied transformation to each element in order. Use a filter to exclude
  /// elements.
  #let map(mapper: function) = array

  /// Keep elements for which the predicate succeeds.
  #let filter(test: function) = array

  /// Combine the supplied elements using a separator.
  #let join(separator: any) = value
)
