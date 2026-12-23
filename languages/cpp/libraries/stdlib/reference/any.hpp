/// Qualify names in `std` after including `<any>`.
namespace std {
  /// The class any describes a type-safe container for single values of any copy constructible type.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any)
  class any {
    /// Changes the contained object to one of type std::decay_t<ValueType> constructed from the arguments.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/emplace)
    std::decay_t<ValueType>& emplace(Args&&... args);
    /// Changes the contained object to one of type std::decay_t<ValueType> constructed from the arguments.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/emplace)
    std::decay_t<ValueType>& emplace(std::initializer_list<U> il, Args&&... args);
    /// Checks whether the object contains a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/has_value)
    bool has_value();
    /// If *this contains a value, destroys the contained value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/reset)
    void reset();
    /// Swaps the content of two any objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/swap)
    void swap(any& other);
    /// Queries the contained type.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/type)
    const std::type_info& type();
  };
  /// Performs type-safe access to the contained object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/any_cast)
  T any_cast(const any& operand);
  /// Performs type-safe access to the contained object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/any_cast)
  T any_cast(any& operand);
  /// Performs type-safe access to the contained object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/any_cast)
  T any_cast(any&& operand);
  /// Performs type-safe access to the contained object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/any_cast)
  const T* any_cast(const any* operand);
  /// Performs type-safe access to the contained object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/any_cast)
  T* any_cast(any* operand);
  /// Defines a type of object to be thrown by the value-returning forms of std::any_cast on failure.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/bad_any_cast)
  class bad_any_cast {
  };
  /// Constructs an any object containing an object of type T, passing the provided arguments to T's constructor.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/make_any)
  std::any make_any(Args&&... args);
  /// Constructs an any object containing an object of type T, passing the provided arguments to T's constructor.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/any/make_any)
  std::any make_any(std::initializer_list<U> il, Args&&... args);
}
