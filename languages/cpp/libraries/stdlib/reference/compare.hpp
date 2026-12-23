/// Qualify names in `std` after including `<compare>`.
namespace std {
  /// The class template std::common_comparison_category provides an alias (as the member typedef type) for the strongest comparison category to which all of the template arguments Ts... can be converted.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/common_comparison_category)
  class common_comparison_category {
  };
  /// The class template std::common_comparison_category provides an alias (as the member typedef type) for the strongest comparison category to which all of the template arguments Ts... can be converted.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/common_comparison_category)
  class common_comparison_category_t {
  };
  /// Performs three-way comparison on subexpressions t and u and produces a result of type std::partial_ordering, even if the operator <=> is unavailable.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/compare_partial_order_fallback)
  requires /* see below */ constexpr std::partial_ordering compare_partial_order_fallback(T&& t, U&& u);
  /// Performs three-way comparison on subexpressions t and u and produces a result of type std::strong_ordering, even if the operator <=> is unavailable.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/compare_strong_order_fallback)
  requires /* see below */ constexpr std::strong_ordering compare_strong_order_fallback(T&& t, U&& u);
  /// Let t and u denote lvalue of const std::remove_reference_t<T> and const std::remove_reference_t<U> respectively, if the expression t <=> u is well-formed, provides the member typedef type equal to decltype(t <=> u), otherwise there is no member type.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/compare_three_way_result)
  class compare_three_way_result;
  /// Include `<compare>` to use `std::compare_three_way_result_t`.
  class compare_three_way_result_t;
  /// Performs three-way comparison on subexpressions t and u and produces a result of type std::weak_ordering, even if the operator <=> is unavailable.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/compare_weak_order_fallback)
  requires /* see below */ constexpr std::weak_ordering compare_weak_order_fallback(T&& t, U&& u);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_eq(std::partial_ordering cmp);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_gt(std::partial_ordering cmp);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_gteq(std::partial_ordering cmp);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_lt(std::partial_ordering cmp);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_lteq(std::partial_ordering cmp);
  /// These functions take a result of 3-way comparison and convert it to the result of one of the six relational operators
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/named_comparison_functions)
  bool is_neq(std::partial_ordering cmp);
  /// Compares two values using 3-way comparison and produces a result of type std::partial_ordering.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/partial_order)
  requires /* see below */ constexpr std::partial_ordering partial_order(T&& t, U&& u);
  /// The class type std::partial_ordering is the result type of a three-way comparison that:
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/partial_ordering)
  class partial_ordering {
  };
  /// Compares two values using 3-way comparison and produces a result of type std::strong_ordering.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/strong_order)
  requires /* see below */ constexpr std::strong_ordering strong_order(T&& t, U&& u);
  /// The class type std::strong_ordering is the result type of a three-way comparison that:
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/strong_ordering)
  class strong_ordering {
  };
  /// The concept std::three_way_comparable specifies that the three way comparison operator <=> on T yield results consistent with the comparison category implied by Cat.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/three_way_comparable)
  class three_way_comparable;
  /// The concept std::three_way_comparable specifies that the three way comparison operator <=> on T yield results consistent with the comparison category implied by Cat.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/three_way_comparable)
  class three_way_comparable_with;
  /// Compares two values using 3-way comparison and produces a result of type std::weak_ordering.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/weak_order)
  requires /* see below */ constexpr std::weak_ordering weak_order(T&& t, U&& u);
  /// The class type std::weak_ordering is the result type of a three-way comparison that:
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/compare/weak_ordering)
  class weak_ordering {
  };
}
