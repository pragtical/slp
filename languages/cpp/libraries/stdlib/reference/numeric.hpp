/// Qualify names in `std` after including `<numeric>`.
namespace std {
  /// Computes the sum of the given value init and the elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/accumulate)
  T accumulate(InputIt first, InputIt last, T init);
  /// Computes the sum of the given value init and the elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/accumulate)
  T accumulate(InputIt first, InputIt last, T init, BinaryOp op);
  /// Computes the saturating addition x + y. This operation (unlike built-in arithmetic operations on integers) behaves as-if it is a mathematical operation with an infinite range. Let q denote the result of such operation. Returns:
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/add_sat)
  T add_sat(T x, T y);
  /// Let T be the value type of decltype(first).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_difference)
  OutputIt adjacent_difference(InputIt first, InputIt last, OutputIt d_first);
  /// Let T be the value type of decltype(first).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_difference)
  ForwardIt2 adjacent_difference(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first);
  /// Let T be the value type of decltype(first).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_difference)
  OutputIt adjacent_difference(InputIt first, InputIt last, OutputIt d_first, BinaryOp op);
  /// Let T be the value type of decltype(first).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_difference)
  ForwardIt2 adjacent_difference(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryOp op);
  /// Computes the saturating division x / y. If T is a signed integer type, x is the smallest (most negative) value of T, and y == -1, returns the greatest value of T; otherwise, returns x / y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/div_sat)
  T div_sat(T x, T y);
  /// Equivalent to exclusive_scan(first, last, d_first, init, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/exclusive_scan)
  OutputIt exclusive_scan(InputIt first, InputIt last, OutputIt d_first, T init);
  /// Equivalent to exclusive_scan(first, last, d_first, init, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/exclusive_scan)
  ForwardIt2 exclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, T init);
  /// Equivalent to exclusive_scan(first, last, d_first, init, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/exclusive_scan)
  OutputIt exclusive_scan(InputIt first, InputIt last, OutputIt d_first, T init, BinaryOp op);
  /// Equivalent to exclusive_scan(first, last, d_first, init, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/exclusive_scan)
  ForwardIt2 exclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, T init, BinaryOp op);
  /// Computes the greatest common divisor of the integers m and n.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/gcd)
  std::common_type_t<M, N> gcd(M m, N n);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  OutputIt inclusive_scan(InputIt first, InputIt last, OutputIt d_first);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  ForwardIt2 inclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  OutputIt inclusive_scan(InputIt first, InputIt last, OutputIt d_first, BinaryOp op);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  ForwardIt2 inclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryOp op);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  OutputIt inclusive_scan(InputIt first, InputIt last, OutputIt d_first, BinaryOp op, T init);
  /// Equivalent to inclusive_scan(first, last, d_first, std::plus<>().
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inclusive_scan)
  ForwardIt2 inclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryOp op, T init);
  /// Computes inner product (i.e. sum of products) or performs ordered map/reduce operation on the range [first1, last1) and the range of std::distance(first1, last1) elements beginning at first2.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inner_product)
  T inner_product(InputIt1 first1, InputIt1 last1, InputIt2 first2, T init);
  /// Computes inner product (i.e. sum of products) or performs ordered map/reduce operation on the range [first1, last1) and the range of std::distance(first1, last1) elements beginning at first2.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inner_product)
  T inner_product(InputIt1 first1, InputIt1 last1, InputIt2 first2, T init, BinaryOp1 op1, BinaryOp2 op2);
  /// Fills the range [first, last) with sequentially increasing values, starting with value and repetitively evaluating ++value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/iota)
  void iota(ForwardIt first, ForwardIt last, T value);
  /// Computes the least common multiple of the integers m and n.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/lcm)
  std::common_type_t<M, N> lcm(M m, N n);
  /// Computes the midpoint of the integers, floating-points, or pointers a and b.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/midpoint)
  T midpoint(T a, T b);
  /// Computes the midpoint of the integers, floating-points, or pointers a and b.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/midpoint)
  T* midpoint(T* a, T* b);
  /// Computes the saturating multiplication x × y. This operation (unlike built-in arithmetic operations on integers) behaves as-if it is a mathematical operation with an infinite range. Let q denote the result of such operation. Returns:
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/mul_sat)
  T mul_sat(T x, T y);
  /// If [first, last) is empty, does nothing.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sum)
  OutputIt partial_sum(InputIt first, InputIt last, OutputIt d_first);
  /// If [first, last) is empty, does nothing.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sum)
  OutputIt partial_sum(InputIt first, InputIt last, OutputIt d_first, BinaryOp op);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  typename std::iterator_traits<InputIt>::value_type reduce(InputIt first, InputIt last);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  typename std::iterator_traits<ForwardIt>::value_type reduce(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  T reduce(InputIt first, InputIt last, T init);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  T reduce(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, T init);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  T reduce(InputIt first, InputIt last, T init, BinaryOp op);
  /// Equivalent to reduce(first, last, typename std::iterator_traits<InputIt>::value_type{}).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reduce)
  T reduce(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, T init, BinaryOp op);
  /// Converts the value x to a value of type T, clamping x between the minimum and maximum values of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/saturate_cast)
  T saturate_cast(U x);
  /// Computes the saturating subtraction x - y. This operation (unlike built-in arithmetic operations on integers) behaves as-if it is a mathematical operation with an infinite range. Let q denote the result of such operation. Returns:
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/sub_sat)
  T sub_sat(T x, T y);
  /// Computes the exclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_exclusive_scan)
  OutputIt transform_exclusive_scan(InputIt first, InputIt last, OutputIt d_first, T init, BinaryOp binary_op, UnaryOp unary_op);
  /// Computes the exclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_exclusive_scan)
  ForwardIt2 transform_exclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, T init, BinaryOp binary_op, UnaryOp unary_op);
  /// Computes the inclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_inclusive_scan)
  OutputIt transform_inclusive_scan(InputIt first, InputIt last, OutputIt d_first, BinaryOp binary_op, UnaryOp unary_op);
  /// Computes the inclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_inclusive_scan)
  ForwardIt2 transform_inclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryOp binary_op, UnaryOp unary_op);
  /// Computes the inclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_inclusive_scan)
  OutputIt transform_inclusive_scan(InputIt first, InputIt last, OutputIt d_first, BinaryOp binary_op, UnaryOp unary_op, T init);
  /// Computes the inclusive prefix sum using op.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_inclusive_scan)
  ForwardIt2 transform_inclusive_scan(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryOp binary_op, UnaryOp unary_op, T init);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(InputIt1 first1, InputIt1 last1, InputIt2 first2, T init);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, T init);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(InputIt1 first1, InputIt1 last1, InputIt2 first2, T init, BinaryOp1 reduce, BinaryOp2 transform);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, T init, BinaryOp1 reduce, BinaryOp2 transform);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(InputIt first, InputIt last, T init, BinaryOp reduce, UnaryOp transform);
  /// Equivalent to transform_reduce(first1, last1, first2, init, std::plus<>(), std::multiplies<>()), effectively parallelized version of the default std::inner_product.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform_reduce)
  T transform_reduce(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, T init, BinaryOp reduce, UnaryOp transform);
}
/// Qualify names in `std::ranges` after including `<numeric>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<numeric>`.
  namespace ranges {
    /// Fills the range [first, last) with sequentially increasing values, starting with value and repetitively evaluating ++value.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/iota)
    requires std::indirectly_writable<O, const T&> constexpr iota_result<O, T> iota(O first, S last, T value);
    /// Fills the range [first, last) with sequentially increasing values, starting with value and repetitively evaluating ++value.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/iota)
    iota_result<ranges::borrowed_iterator_t<R>, T> iota(R&& r, T value);
    /// Include `<numeric>` to use `std::ranges::iota_result`.
    class iota_result;
  }
}
