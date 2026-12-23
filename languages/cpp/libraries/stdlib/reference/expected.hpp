/// Qualify names in `std` after including `<expected>`.
namespace std {
  /// Defines a type of object to be thrown by std::expected::value when accessing an expected object that contains an unexpected value. bad_expected_access<E> stores a copy of the unexpected value.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/expected/bad_expected_access)
  class bad_expected_access;
  /// The class template std::expected provides a way to represent either of two values: an expected value of type T, or an unexpected value of type E. std::expected is never valueless.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/expected)
  class expected;
  /// A tag type for in-place construction of an unexpected value in an std::expected object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/expected/unexpect_t)
  class unexpect;
  /// A tag type for in-place construction of an unexpected value in an std::expected object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/expected/unexpect_t)
  class unexpect_t;
  /// std::unexpected() is called by the C++ runtime when a dynamic exception specification is violated: an exception is thrown from a function whose exception specification forbids exceptions of this type.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/unexpected)
  void unexpected();
}
