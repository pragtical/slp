/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Store two values accessible through `first` and `second` or a structured binding.
  class pair {
  };
  /// Cast to an expiring value so a move overload can take ownership. The cast alone
  /// transfers nothing.
  std::remove_reference_t<T>&& move(T&& value);
  /// Construct a pair and deduce the element types from the two arguments.
  std::pair make_pair(T1&& x, T2&& y);
}
