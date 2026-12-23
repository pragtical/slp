/// Qualify names in `std` after including `<variant>`.
namespace std {
  /// std::bad_variant_access is the type of the exception thrown in the following situations:
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/bad_variant_access)
  class bad_variant_access {
  };
  /// Index-based non-throwing accessor: If pv is not a null pointer and pv->index() == I, returns a pointer to the value stored in the variant pointed to by pv. Otherwise, returns a null pointer value. The call is ill-formed if I is not a valid index in the variant.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/get_if)
  std::add_pointer_t<std::variant_alternative_t<I, std::variant<Types...>>> get_if(std::variant<Types...>* pv);
  /// Index-based non-throwing accessor: If pv is not a null pointer and pv->index() == I, returns a pointer to the value stored in the variant pointed to by pv. Otherwise, returns a null pointer value. The call is ill-formed if I is not a valid index in the variant.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/get_if)
  std::add_pointer_t<const std::variant_alternative_t<I, std::variant<Types...>>> get_if(const std::variant<Types...>* pv);
  /// Checks if the variant v holds the alternative T. The call is ill-formed if T does not appear exactly once in Types...
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/holds_alternative)
  bool holds_alternative(const std::variant<Types...>& v);
  /// Unit type intended for use as a well-behaved empty alternative in std::variant. In particular, a variant of non-default-constructible types may list std::monostate as its first alternative: this makes the variant itself default-constructible.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/monostate)
  class monostate {
  };
  /// The class template std::variant represents a type-safe union. An instance of std::variant at any given time either holds a value of one of its alternative types, or in the case of error - no value (this state is hard to achieve, see valueless_by_exception).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant)
  class variant {
    /// Creates a new value in-place, in an existing variant object
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/emplace)
    T& emplace(Args&&... args);
    /// Creates a new value in-place, in an existing variant object
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/emplace)
    T& emplace(std::initializer_list<U> il, Args&&... args);
    /// Returns the zero-based index of the alternative that is currently held by the variant.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/index)
    std::size_t index();
    /// Swaps two variant objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/swap)
    void swap(variant& rhs);
    /// Returns false if and only if the variant holds a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/valueless_by_exception)
    bool valueless_by_exception();
  };
  /// Provides compile-time indexed access to the types of the alternatives of the possibly cv-qualified variant, combining cv-qualifications of the variant (if any) with the cv-qualifications of the alternative.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/variant_alternative)
  class variant_alternative {
  };
  /// Provides compile-time indexed access to the types of the alternatives of the possibly cv-qualified variant, combining cv-qualifications of the variant (if any) with the cv-qualifications of the alternative.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/variant_alternative)
  class variant_alternative_t {
  };
  /// This is a special value equal to the largest value representable by the type std::size_t, used as the return value of index() when valueless_by_exception() is true.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/variant_npos)
  extern auto variant_npos;
  /// Provides access to the number of alternatives in a possibly cv-qualified variant as a compile-time constant expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/variant_size)
  class variant_size {
  };
  /// Provides access to the number of alternatives in a possibly cv-qualified variant as a compile-time constant expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/variant_size)
  extern auto variant_size_v;
  /// Applies the visitor vis (a Callable that can be called with any combination of types from the variant) to the variant held by self.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variant/visit)
  R visit(this Self&& self, Visitor&& vis);
}
