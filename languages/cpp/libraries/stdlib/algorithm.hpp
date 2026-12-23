/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {

  /// Sort the half-open range `[first, last)`. Pass a third argument for a custom comparison.
  void sort(RandomIt first, RandomIt last);

  /// Return the first matching iterator or `last`.
  InputIt find(InputIt first, InputIt last, const T &value);
  /// Find the first element satisfying a predicate. The end iterator signals that no element
  /// matched.
  InputIt find_if(InputIt first, InputIt last, Predicate pred);
  /// Copy a half-open range to an output iterator. Use `std::back_inserter(out)` to grow the
  /// output.
  OutputIt copy(InputIt first, InputIt last, OutputIt dest);

  /// Reverse the order of the elements.
  void reverse(BidirIt first, BidirIt last);

  /// Select the smallest of the supplied values.
  const T& min(const T &a, const T &b);

  /// Select the largest of the supplied values.
  const T& max(const T &a, const T &b);
  /// Count matching elements. In a container with unique keys the result is either zero or
  /// one.
  difference_type count(InputIt first, InputIt last, const T &value);
  /// Apply a callable to each input element and store the results through the output
  /// iterator.
  OutputIt transform(InputIt first, InputIt last, OutputIt dest, UnaryOp op);
}
