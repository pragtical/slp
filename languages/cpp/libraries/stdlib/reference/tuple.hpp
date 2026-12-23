/// Qualify names in `std` after including `<tuple>`.
namespace std {
  /// Invoke the Callable object f with the elements of t as arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/apply)
  auto apply(...);
  /// Constructs a tuple of references to the arguments in args suitable for forwarding as an argument to a function. The tuple has rvalue reference data members when rvalues are used as arguments, and otherwise has lvalue reference data members.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/forward_as_tuple)
  std::tuple<Types&&...> forward_as_tuple(Types&&... args);
  /// Construct an object of type T, using the elements of the tuple t as the arguments to the constructor.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/make_from_tuple)
  T make_from_tuple(Tuple&& t);
  /// Creates a tuple object, deducing the target type from the types of arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/make_tuple)
  std::tuple<VTypes...> make_tuple(Types&&... args);
  /// Creates a tuple of lvalue references to its arguments or instances of std::ignore.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/tie)
  std::tuple<Types&...> tie(Types&... args);
  /// Class template std::tuple is a fixed-size collection of heterogeneous values. It is a generalization of std::pair.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple)
  class tuple {
    /// Calls swap (which might be std::swap, or might be found via ADL) for each element in *this and its corresponding element in other.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/swap)
    void swap(tuple& other);
    /// Calls swap (which might be std::swap, or might be found via ADL) for each element in *this and its corresponding element in other.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/swap)
    void swap(const tuple& other);
  };
  /// Constructs a tuple that is a concatenation of all tuples in args. The element types /* CTypes */ of the returned tuple is formed by concatenating the elements type packs of all std::tuple(until C++23)tuple-like(since C++23) types in Tuples in order.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/tuple_cat)
  std::tuple</* CTypes */...> tuple_cat(Tuples&&... args);
  /// Include `<tuple>` to use `std::tuple_element_t`.
  class tuple_element_t;
  /// Provides access to the number of elements in a tuple as a compile-time constant expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/tuple/tuple_size)
  extern auto tuple_size_v;
}
