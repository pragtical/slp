/// Qualify names in `std` after including `<optional>`.
namespace std {
  /// Defines a type of object to be thrown by std::optional::value when accessing an optional object that does not contain a value.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/bad_optional_access)
  class bad_optional_access {
  };
  /// Creates an optional object from value. Effectively calls std::optional<std::decay_t<T>>(std::forward<T>(value)).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/make_optional)
  std::optional<std::decay_t<T>> make_optional(T&& value);
  /// Creates an optional object from value. Effectively calls std::optional<std::decay_t<T>>(std::forward<T>(value)).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/make_optional)
  std::optional<T> make_optional(Args&&... args);
  /// Creates an optional object from value. Effectively calls std::optional<std::decay_t<T>>(std::forward<T>(value)).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/make_optional)
  std::optional<T> make_optional(std::initializer_list<U> il, Args&&... args);
  /// std::nullopt is a constant of type std::nullopt_t. Used to indicate that an std::optional does not contain a value.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/nullopt)
  extern auto nullopt;
  /// std::nullopt_t is an empty class type used to indicate that an std::optional does not contain a value.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/nullopt_t)
  class nullopt_t {
  };
  /// The class template std::optional manages an optional contained value, i.e. a value that may or may not be present.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional)
  class optional {
    /// Constructs the contained value in-place. If *this already contains a value before the call, the contained value is destroyed by calling its destructor.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/emplace)
    T& emplace(Args&&... args);
    /// Constructs the contained value in-place. If *this already contains a value before the call, the contained value is destroyed by calling its destructor.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/emplace)
    T& emplace(std::initializer_list<U> ilist, Args&&... args);
    /// Checks whether *this contains a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/operator_bool)
    bool has_value();
    /// If *this contains a value, destroy that value as if by value().T::~T(). Otherwise, there are no effects.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/reset)
    void reset();
    /// Swaps the contents with those of other.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/swap)
    void swap(optional& other);
    /// If *this contains a value, returns a reference to the contained value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/value)
    T& value();
    /// Returns the contained value if *this has a value, otherwise returns default_value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/optional/value_or)
    T value_or(U&& default_value);
  };
}
