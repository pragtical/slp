/// Qualify names in `std` after including `<typeindex>`.
namespace std {
  /// The type_index class is a wrapper class around a std::type_info object, that can be used as index in associative and unordered associative containers. The relationship with type_info object is maintained through a pointer, therefore type_index is CopyConstructible and CopyAssignable.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/type_index)
  class type_index {
    /// Returns the hash code of the associated std::type_info object. Equivalent to calling type_info::hash_code directly.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/type_index/hash_code)
    std::size_t hash_code();
    /// Returns the name of the associated std::type_info object. Equivalent to calling std::type_info::name() directly.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/type_index/name)
    const char* name();
  };
}
