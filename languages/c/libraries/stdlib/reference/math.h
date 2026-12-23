/// 1-3) Computes (x * y) + z as if to infinite precision and rounded only once to fit the result type.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/fma)
#define FP_FAST_FMA

/// 1-3) Computes (x * y) + z as if to infinite precision and rounded only once to fit the result type.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/fma)
#define FP_FAST_FMAF

/// 1-3) Computes (x * y) + z as if to infinite precision and rounded only once to fit the result type.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/fma)
#define FP_FAST_FMAL

/// 1-3) Extracts the value of the unbiased exponent from the floating-point argument arg, and returns it as a signed integer value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/ilogb)
#define FP_ILOGB0

/// 1-3) Extracts the value of the unbiased exponent from the floating-point argument arg, and returns it as a signed integer value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/ilogb)
#define FP_ILOGBNAN

/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/FP_categories)
#define FP_INFINITE

/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/FP_categories)
#define FP_NAN

/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/FP_categories)
#define FP_NORMAL

/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/FP_categories)
#define FP_SUBNORMAL

/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/FP_categories)
#define FP_ZERO

/// The HUGE_VALF, HUGE_VAL and HUGE_VALL macros expand to positive floating-point constant expressions which compare equal to the values returned by floating-point functions and operators in case of overflow (see math_errhandling).
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/HUGE_VAL)
#define HUGE_VALF

/// The HUGE_VALF, HUGE_VAL and HUGE_VALL macros expand to positive floating-point constant expressions which compare equal to the values returned by floating-point functions and operators in case of overflow (see math_errhandling).
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/HUGE_VAL)
#define HUGE_VALL

/// The macro constant math_errhandling expands to an expression of type int that is either equal to MATH_ERRNO, or equal to MATH_ERREXCEPT, or equal to their bitwise OR (MATH_ERRNO | MATH_ERREXCEPT).
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/math_errhandling)
#define MATH_ERREXCEPT

/// The macro constant math_errhandling expands to an expression of type int that is either equal to MATH_ERRNO, or equal to MATH_ERREXCEPT, or equal to their bitwise OR (MATH_ERRNO | MATH_ERREXCEPT).
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/math_errhandling)
#define MATH_ERRNO

/// The types float_t and double_t are floating types at least as wide as float and double, respectively, and such that double_t is at least as wide as float_t. The value of FLT_EVAL_METHOD determines the types of float_t and double_t.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/float_t)
typedef struct double_t double_t;

/// The types float_t and double_t are floating types at least as wide as float and double, respectively, and such that double_t is at least as wide as float_t. The value of FLT_EVAL_METHOD determines the types of float_t and double_t.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/float_t)
typedef struct float_t float_t;

/// Categorizes floating-point value arg into the following categories: zero, subnormal, normal, infinite, NAN, or implementation-defined category. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/fpclassify)
#define fpclassify(x)

/// Determines if the given floating-point number arg has finite value i.e. it is normal, subnormal or zero, but not infinite or NaN. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isfinite)
#define isfinite(x)

/// Determines if the floating-point number x is greater than the floating-point number (y), without setting floating-point exceptions.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isgreater)
#define isgreater(x, y)

/// Determines if the floating-point number x is greater than or equal to the floating-point number y, without setting floating-point exceptions.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isgreaterequal)
#define isgreaterequal(x, y)

/// Determines if the given floating-point number arg is positive or negative infinity. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isinf)
#define isinf(x)

/// Determines if the floating-point number x is less than the floating-point number y, without setting floating-point exceptions.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isless)
#define isless(x, y)

/// Determines if the floating-point number x is less than or equal to the floating-point number y, without setting floating-point exceptions.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/islessequal)
#define islessequal(x, y)

/// Determines if the floating-point number x is less than or greater than the floating-point number y, without setting floating-point exceptions.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/islessgreater)
#define islessgreater(x, y)

/// Determines if the given floating-point number arg is a not-a-number (NaN) value. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isnan)
#define isnan(x)

/// Determines if the given floating-point number arg is normal, i.e. is neither zero, subnormal, infinite, nor NaN. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isnormal)
#define isnormal(x)

/// Determines if the floating point numbers x and y are unordered, that is, one or both are NaN and thus cannot be meaningfully compared with each other.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/isunordered)
#define isunordered(x, y)

/// The macro constant math_errhandling expands to an expression of type int that is either equal to MATH_ERRNO, or equal to MATH_ERREXCEPT, or equal to their bitwise OR (MATH_ERRNO | MATH_ERREXCEPT).
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/math_errhandling)
#define math_errhandling

/// Converts the implementation-defined character string arg into the corresponding quiet NaN value, as if by calling the appropriate parsing function strtoX, as follows:
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/nan)
double nan(const char* arg);

/// Converts the implementation-defined character string arg into the corresponding quiet NaN value, as if by calling the appropriate parsing function strtoX, as follows:
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/nan)
float nanf(const char* arg);

/// Converts the implementation-defined character string arg into the corresponding quiet NaN value, as if by calling the appropriate parsing function strtoX, as follows:
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/nan)
long double nanl(const char* arg);

/// 1-3) Computes the floating-point remainder of the division operation x/y as the remainder() function does. Additionally, the sign and at least the three of the last bits of x/y will be stored in quo, sufficient to determine the octant of the result within a period.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/remquo)
double remquo(double x, double y, int *quo);

/// 1-3) Computes the floating-point remainder of the division operation x/y as the remainder() function does. Additionally, the sign and at least the three of the last bits of x/y will be stored in quo, sufficient to determine the octant of the result within a period.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/remquo)
#define remquo(x, y, quo);

/// 1-3) Computes the floating-point remainder of the division operation x/y as the remainder() function does. Additionally, the sign and at least the three of the last bits of x/y will be stored in quo, sufficient to determine the octant of the result within a period.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/remquo)
float remquof(float x, float y, int *quo);

/// 1-3) Computes the floating-point remainder of the division operation x/y as the remainder() function does. Additionally, the sign and at least the three of the last bits of x/y will be stored in quo, sufficient to determine the octant of the result within a period.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/remquo)
long double remquol(long double x, long double y, int *quo);

/// Determines if the given floating-point number arg is negative. The macro returns an integral value.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/signbit)
#define signbit(x)
