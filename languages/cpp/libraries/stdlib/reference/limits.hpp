/// Qualify names in `std` after including `<limits>`.
namespace std {
  /// Include `<limits>` to use `std::denorm_absent`.
  class denorm_absent;
  /// Include `<limits>` to use `std::denorm_indeterminate`.
  class denorm_indeterminate;
  /// Include `<limits>` to use `std::denorm_present`.
  class denorm_present;
  /// Enumeration constants of type std::float_denorm_style indicate support of subnormal values by floating-point types.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/float_denorm_style)
  class float_denorm_style;
  /// Enumeration constants of type std::float_round_style indicate the rounding style used by floating-point arithmetic whenever a result of an expression is stored in an object of a floating-point type. The values are:
  /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/float_round_style)
  class float_round_style;
  /// The std::numeric_limits class template provides a standardized way to query various properties of arithmetic types (e.g. the largest possible value for type int is std::numeric_limits<int>::max()).
  /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits)
  class numeric_limits {
    /// Returns the minimum positive subnormal value of the type T, if std::numeric_limits<T>::has_denorm != std::denorm_absent, otherwise returns std::numeric_limits<T>::min() for floating point types and T() for all other types. Only meaningful for floating-point types.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/denorm_min)
    static T denorm_min();
    /// Returns the machine epsilon, that is, the difference between 1.0 and the next value representable by the floating-point type T. It is only meaningful if std::numeric_limits<T>::is_integer == false.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/epsilon)
    static T epsilon();
    /// Returns the special value "positive infinity", as represented by the floating-point type T. Only meaningful if std::numeric_limits<T>::has_infinity == true. In IEEE 754, the most common binary representation of floating-point numbers, the positive infinity is the value with all bits of the exponent set and all bits of the fraction cleared.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/infinity)
    static T infinity();
    /// Returns the lowest finite value representable by the numeric type T, that is, a finite value x such that there is no other finite value y where y < x. This is different from std::numeric_limits<T>::min() for floating-point types. Only meaningful for bounded types.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/lowest)
    static constexpr T lowest();
    /// Returns the maximum finite value representable by the numeric type T. Meaningful for all bounded types.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/max)
    static T max();
    /// Returns the minimum finite value representable by the numeric type T.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/min)
    static T min();
    /// Returns the special value "quiet not-a-number", as represented by the floating-point type T. 
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/quiet_NaN)
    static T quiet_NaN();
    /// Returns the largest possible rounding error in ULPs (units in the last place) as defined by ISO 10967, which can vary from 0.5 (rounding to the nearest digit) to 1.0 (rounding to zero or to infinity). It is only meaningful if std::numeric_limits<T>::is_integer == false.
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/round_error)
    static T round_error();
    /// Returns the special value "signaling not-a-number", as represented by the floating-point type T. 
    /// [cppreference](https://en.cppreference.com/w/cpp/types/numeric_limits/signaling_NaN)
    static T signaling_NaN();
  };
  /// Include `<limits>` to use `std::round_indeterminate`.
  class round_indeterminate;
  /// Include `<limits>` to use `std::round_to_nearest`.
  class round_to_nearest;
  /// Include `<limits>` to use `std::round_toward_infinity`.
  class round_toward_infinity;
  /// Include `<limits>` to use `std::round_toward_neg_infinity`.
  class round_toward_neg_infinity;
  /// Include `<limits>` to use `std::round_toward_zero`.
  class round_toward_zero;
}
