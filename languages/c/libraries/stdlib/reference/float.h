/// conversion from float/double/long double to decimal with at least FLT_DECIMAL_DIG/DBL_DECIMAL_DIG/LDBL_DECIMAL_DIG digits and back is the identity conversion: this is the decimal precision required to serialize/deserialize a floating-point value. Defined to at least 6, 10, and 10 respectively, or 9 for IEEE float and 17 for IEEE double (see also the C++ analog: max_digits10).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_DECIMAL_DIG

/// number of decimal digits that are guaranteed to be preserved in text → float/double/long double → text roundtrip without change due to rounding or overflow (see the C++ analog digits10 for detail).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_DIG

/// absolute value difference between 1.0 and the next representable value for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_EPSILON

/// whether the type supports subnormal (denormal) numbers:.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_HAS_SUBNORM

/// number of base-FLT_RADIX digits that are in the floating-point mantissa and that can be represented without losing precision for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MANT_DIG

/// maximum finite value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MAX

/// maximum positive integer such that 10 raised to that power is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MAX_10_EXP

/// maximum positive integer such that FLT_RADIX raised by power one less than that integer is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MAX_EXP

/// minimum, normalized, positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MIN

/// minimum negative integer such that 10 raised to that power is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MIN_10_EXP

/// minimum negative integer such that FLT_RADIX raised by power one less than that integer is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_MIN_EXP

/// minimum positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DBL_TRUE_MIN

/// conversion from long double to decimal with at least DECIMAL_DIG digits and back to long double is the identity conversion: this is the decimal precision required to serialize/deserialize a long double.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define DECIMAL_DIG

/// conversion from float/double/long double to decimal with at least FLT_DECIMAL_DIG/DBL_DECIMAL_DIG/LDBL_DECIMAL_DIG digits and back is the identity conversion: this is the decimal precision required to serialize/deserialize a floating-point value. Defined to at least 6, 10, and 10 respectively, or 9 for IEEE float and 17 for IEEE double (see also the C++ analog: max_digits10).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_DECIMAL_DIG

/// number of decimal digits that are guaranteed to be preserved in text → float/double/long double → text roundtrip without change due to rounding or overflow (see the C++ analog digits10 for detail).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_DIG

/// absolute value difference between 1.0 and the next representable value for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_EPSILON

/// specifies in what precision all arithmetic operations are done.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_EVAL_METHOD

/// whether the type supports subnormal (denormal) numbers:.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_HAS_SUBNORM

/// number of base-FLT_RADIX digits that are in the floating-point mantissa and that can be represented without losing precision for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MANT_DIG

/// maximum finite value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MAX

/// maximum positive integer such that 10 raised to that power is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MAX_10_EXP

/// maximum positive integer such that FLT_RADIX raised by power one less than that integer is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MAX_EXP

/// minimum, normalized, positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MIN

/// minimum negative integer such that 10 raised to that power is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MIN_10_EXP

/// minimum negative integer such that FLT_RADIX raised by power one less than that integer is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_MIN_EXP

/// the radix (integer base) used by the representation of all three floating-point types.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_RADIX

/// rounding mode of floating-point arithmetic.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_ROUNDS

/// minimum positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define FLT_TRUE_MIN

/// conversion from float/double/long double to decimal with at least FLT_DECIMAL_DIG/DBL_DECIMAL_DIG/LDBL_DECIMAL_DIG digits and back is the identity conversion: this is the decimal precision required to serialize/deserialize a floating-point value. Defined to at least 6, 10, and 10 respectively, or 9 for IEEE float and 17 for IEEE double (see also the C++ analog: max_digits10).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_DECIMAL_DIG

/// number of decimal digits that are guaranteed to be preserved in text → float/double/long double → text roundtrip without change due to rounding or overflow (see the C++ analog digits10 for detail).
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_DIG

/// absolute value difference between 1.0 and the next representable value for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_EPSILON

/// whether the type supports subnormal (denormal) numbers:.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_HAS_SUBNORM

/// number of base-FLT_RADIX digits that are in the floating-point mantissa and that can be represented without losing precision for float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MANT_DIG

/// maximum finite value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MAX

/// maximum positive integer such that 10 raised to that power is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MAX_10_EXP

/// maximum positive integer such that FLT_RADIX raised by power one less than that integer is a representable finite float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MAX_EXP

/// minimum, normalized, positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MIN

/// minimum negative integer such that 10 raised to that power is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MIN_10_EXP

/// minimum negative integer such that FLT_RADIX raised by power one less than that integer is a normalized float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_MIN_EXP

/// minimum positive value of float, double and long double respectively.
/// [cppreference](https://en.cppreference.com/w/c/types/limits)
#define LDBL_TRUE_MIN
