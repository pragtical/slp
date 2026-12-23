/// Qualify names in `std` after including `<utility>`.
namespace std {
  /// Forms lvalue reference to const type of t.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/as_const)
  std::add_const_t<T>& as_const(T& t);
  /// Forms lvalue reference to const type of t.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/as_const)
  void as_const(const T&&);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_equal(T t, U u);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_greater(T t, U u);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_greater_equal(T t, U u);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_less(T t, U u);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_less_equal(T t, U u);
  /// Compare the values of two integers t and u. Unlike builtin comparison operators, negative signed integers always compare less than (and not equal to) unsigned integers: the comparison is safe against non-value-preserving integer conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/intcmp)
  bool cmp_not_equal(T t, U u);
  /// Helper template for writing expressions that appear in unevaluated contexts, typically the operand of decltype. In unevaluated context, this helper template converts any type T (which may be an incomplete type) to an expression of that type, making it possible to use member functions of T without the need to go through constructors.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/declval)
  typename std::add_rvalue_reference<T>::type declval();
  /// Replaces the value of obj with new_value and returns the old value of obj.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/exchange)
  T exchange(T& obj, U&& new_value);
  /// Forwards lvalues as either lvalues or as rvalues, depending on T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/forward)
  T&& forward(typename std::remove_reference<T>::type& t);
  /// Forwards lvalues as either lvalues or as rvalues, depending on T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/forward)
  T&& forward(std::remove_reference_t<T>& t);
  /// Forwards lvalues as either lvalues or as rvalues, depending on T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/forward)
  T&& forward(typename std::remove_reference<T>::type&& t);
  /// Forwards lvalues as either lvalues or as rvalues, depending on T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/forward)
  T&& forward(std::remove_reference_t<T>&& t);
  /// Returns a reference to x which has similar properties to T&&.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/forward_like)
  auto&& forward_like(U&& x);
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  extern auto in_place;
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  extern auto in_place_index;
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  class in_place_index_t {
  };
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  class in_place_t {
  };
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  extern auto in_place_type;
  /// 1,3,5) The type/type templates std::in_place_t, std::in_place_type_t and std::in_place_index_t can be used in the constructor's parameter list to match the intended tag.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_place)
  class in_place_type_t {
  };
  /// Returns true if the value of t is in the range of values that can be represented in R, that is, if t can be converted to R in a value-preserving manner.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/in_range)
  bool in_range(T t);
  /// The class template std::integer_sequence represents a compile-time sequence of integers. When used as an argument to a function template, the parameter pack Ints can be deduced and used in pack expansion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/integer_sequence)
  class index_sequence {
  };
  /// The class template std::integer_sequence represents a compile-time sequence of integers. When used as an argument to a function template, the parameter pack Ints can be deduced and used in pack expansion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/integer_sequence)
  class index_sequence_for {
  };
  /// The class template std::integer_sequence represents a compile-time sequence of integers. When used as an argument to a function template, the parameter pack Ints can be deduced and used in pack expansion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/integer_sequence)
  class integer_sequence {
  };
  /// The class template std::integer_sequence represents a compile-time sequence of integers. When used as an argument to a function template, the parameter pack Ints can be deduced and used in pack expansion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/integer_sequence)
  class make_index_sequence {
  };
  /// The class template std::integer_sequence represents a compile-time sequence of integers. When used as an argument to a function template, the parameter pack Ints can be deduced and used in pack expansion.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/integer_sequence)
  class make_integer_sequence {
  };
  /// Creates a std::pair object, deducing the target type from the types of arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/make_pair)
  std::pair<T1, T2> make_pair(T1 x, T2 y);
  /// Creates a std::pair object, deducing the target type from the types of arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/make_pair)
  std::pair</*V1*/, /*V2*/> make_pair(T1&& x, T2&& y);
  /// std::move_if_noexcept obtains an rvalue reference to its argument if its move constructor does not throw exceptions or if there is no copy constructor (move-only type), otherwise obtains an lvalue reference to its argument. It is typically used to combine move semantics with strong exception guarantee.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/move_if_noexcept)
  /* see below */ move_if_noexcept(T& x);
  /// Include `<utility>` to use `std::nontype`.
  class nontype;
  /// Include `<utility>` to use `std::nontype_t`.
  class nontype_t;
  /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
  class pair {
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
  /// std::piecewise_construct_t is an empty class tag type used to disambiguate between different functions that take two tuple arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/piecewise_construct)
  extern auto piecewise_construct;
  /// std::piecewise_construct_t is an empty class tag type used to disambiguate between different functions that take two tuple arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/piecewise_construct_t)
  class piecewise_construct_t {
  };
  /// Converts an enumeration to its underlying type. Equivalent to return static_cast<std::underlying_type_t<Enum>>(e);.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_underlying)
  std::underlying_type_t<Enum> to_underlying(Enum e);
  /// Invokes undefined behavior at a given point.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/unreachable)
  void unreachable();
}
