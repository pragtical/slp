/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Own a value that may be absent. Check `has_value()` before dereferencing or use
  /// `value_or` for a fallback.
  class optional {
    /// Test whether an optional contains a value. An engaged optional converts to true even if
    /// its contained value is zero.
    bool has_value();
    /// Access the stored value by reference. An empty optional throws
    /// `std::bad_optional_access`.
    T & value();
    /// Return the stored value or a converted default. For example, `port.value_or(8080)`.
    T value_or(U &&fallback);
    /// Release the current value and leave the receiver empty.
    void reset();
    /// Construct the new element directly from the supplied constructor arguments.
    T & emplace(Args&&... args);
  };
}
