/// Qualify names in `std` after including `<cstddef>`.
namespace std {
  /// std::byte is a distinct type that implements the concept of byte as specified in the C++ language definition.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/byte)
  class byte {
  };
  /// std::max_align_t is a standard-layout TrivialType(until C++26)TriviallyCopyable type(since C++26) whose alignment requirement is at least as strict (as large) as that of every scalar type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/max_align_t)
  class max_align_t {
  };
  /// std::nullptr_t is the type of the null pointer literal nullptr. It is a distinct type that is not itself a pointer type or a pointer to member type. Prvalues of this type are null pointer constants, and may be implicitly converted to any pointer and pointer to member type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/nullptr_t)
  class nullptr_t {
  };
  /// std::ptrdiff_t is the signed integer type of the result of subtracting two pointers.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/ptrdiff_t)
  class ptrdiff_t {
  };
  /// std::byte is a distinct type that implements the concept of byte as specified in the C++ language definition.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/byte)
  auto to_integer(...);
}
