/// Qualify names in `std` after including `<typeinfo>`.
namespace std {
  /// An exception of this type is thrown when a dynamic_cast to a reference type fails the run-time check (e.g. because the types are not related by inheritance), and also from std::use_facet if the requested facet does not exist in the locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/bad_cast)
  class bad_cast {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// An exception of this type is thrown when a typeid operator is applied to a dereferenced null pointer value of a polymorphic type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/bad_typeid)
  class bad_typeid {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// The class type_info holds implementation-specific information about a type, including the name of the type and means to compare two types for equality or collating order. This is the class returned by the typeid operator.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/type_info)
  class type_info {
    /// Returns true if the type of this type_info precedes the type of rhs in the implementation's collation order. No guarantees are given; in particular, the collation order can change between the invocations of the same program.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/type_info/before)
    bool before(const type_info& rhs);
    /// Returns an unspecified value (here denoted by hash code) such that for all std::type_info objects referring to the same type, their hash code is the same.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/type_info/hash_code)
    std::size_t hash_code();
    /// Returns an implementation defined null-terminated character string containing the name of the type. No guarantees are given; in particular, the returned string can be identical for several types and change between invocations of the same program.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/type_info/name)
    const char* name();
  };
}
