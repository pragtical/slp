/// Include `<cmath>` to use `FP_FAST_FMA`.
#define FP_FAST_FMA
/// Include `<cmath>` to use `FP_FAST_FMAF`.
#define FP_FAST_FMAF
/// Include `<cmath>` to use `FP_FAST_FMAL`.
#define FP_FAST_FMAL
/// Include `<cmath>` to use `FP_ILOGB0`.
#define FP_ILOGB0
/// Include `<cmath>` to use `FP_ILOGBNAN`.
#define FP_ILOGBNAN
/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/FP_categories)
#define FP_INFINITE
/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/FP_categories)
#define FP_NAN
/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/FP_categories)
#define FP_NORMAL
/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/FP_categories)
#define FP_SUBNORMAL
/// The FP_NORMAL, FP_SUBNORMAL, FP_ZERO, FP_INFINITE, FP_NAN macros each represent a distinct category of floating-point numbers. They all expand to an integer constant expression.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/FP_categories)
#define FP_ZERO
/// The macros HUGE_VALF, HUGE_VAL and HUGE_VALL macros expand to positive floating point constant expressions which compare equal to the values returned by floating-point functions and operators in case of overflow (see math_errhandling).
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/HUGE_VAL)
#define HUGE_VAL
/// The macros HUGE_VALF, HUGE_VAL and HUGE_VALL macros expand to positive floating point constant expressions which compare equal to the values returned by floating-point functions and operators in case of overflow (see math_errhandling).
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/HUGE_VAL)
#define HUGE_VALF
/// The macros HUGE_VALF, HUGE_VAL and HUGE_VALL macros expand to positive floating point constant expressions which compare equal to the values returned by floating-point functions and operators in case of overflow (see math_errhandling).
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/HUGE_VAL)
#define HUGE_VALL
/// If the implementation supports floating-point infinities, the macro INFINITY expands to constant expression of type float which evaluates to positive or unsigned infinity.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/INFINITY)
#define INFINITY
/// The macro constant math_errhandling expands to an expression of type int that is either equal to MATH_ERRNO, or equal to MATH_ERREXCEPT, or equal to their bitwise OR (MATH_ERRNO | MATH_ERREXCEPT).
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/math_errhandling)
#define MATH_ERREXCEPT
/// The macro constant math_errhandling expands to an expression of type int that is either equal to MATH_ERRNO, or equal to MATH_ERREXCEPT, or equal to their bitwise OR (MATH_ERRNO | MATH_ERREXCEPT).
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/math_errhandling)
#define MATH_ERRNO
/// The macro NAN expands to constant expression of type float which evaluates to a quiet not-a-number (QNaN) value. If the implementation does not support QNaNs, this macro constant is not defined.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/NAN)
#define NAN
/// Qualify names in `std` after including `<cmath>`.
namespace std {
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  float acos(float num);
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  /*floating-point-type*/ acos(/*floating-point-type*/ num);
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  /*deduced-simd-t*/<V> acos(const V& v_num);
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  double acos(Integer num);
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  float acosf(float num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  float acosh(float num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  /*floating-point-type*/ acosh(/*floating-point-type*/ num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  /*deduced-simd-t*/<V> acosh(const V& v_num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  double acosh(Integer num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  float acoshf(float num);
  /// 1-3) Computes the inverse hyperbolic cosine of num. The library provides overloads of std::acosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acosh)
  long double acoshl(long double num);
  /// 1-3) Computes the principal value of the arc cosine of num. The library provides overloads of std::acos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/acos)
  long double acosl(long double num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  float asin(float num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  /*floating-point-type*/ asin(/*floating-point-type*/ num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  /*deduced-simd-t*/<V> asin(const V& v_num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  double asin(Integer num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  float asinf(float num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  float asinh(float num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  /*floating-point-type*/ asinh(/*floating-point-type*/ num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  /*deduced-simd-t*/<V> asinh(const V& v_num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  double asinh(Integer num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  float asinhf(float num);
  /// 1-3) Computes the inverse hyperbolic sine of num. The library provides overloads of std::asinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asinh)
  long double asinhl(long double num);
  /// 1-3) Computes the principal value of the arc sine of num. The library provides overloads of std::asin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/asin)
  long double asinl(long double num);
  /// 1-3) Computes the associated Laguerre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_laguerre)
  float assoc_laguerre(unsigned int n, unsigned int m, float x);
  /// 1-3) Computes the associated Laguerre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_laguerre)
  /* floating-point-type */ assoc_laguerre(unsigned int n, unsigned int m, /* floating-point-type */ x);
  /// 1-3) Computes the associated Laguerre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_laguerre)
  double assoc_laguerre(unsigned int n, unsigned int m, Integer x);
  /// 1-3) Computes the associated Laguerre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_laguerre)
  float assoc_laguerref(unsigned int n, unsigned int m, float x);
  /// 1-3) Computes the associated Laguerre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_laguerre)
  long double assoc_laguerrel(unsigned int n, unsigned int m, long double x);
  /// 1-3) Computes the Associated Legendre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_legendre)
  float assoc_legendre(unsigned int n, unsigned int m, float x);
  /// 1-3) Computes the Associated Legendre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_legendre)
  /* floating-point-type */ assoc_legendre(unsigned int n, unsigned int m, /* floating-point-type */ x);
  /// 1-3) Computes the Associated Legendre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_legendre)
  double assoc_legendre(unsigned int n, unsigned int m, Integer x);
  /// 1-3) Computes the Associated Legendre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_legendre)
  float assoc_legendref(unsigned int n, unsigned int m, float x);
  /// 1-3) Computes the Associated Legendre polynomials of the degree n, order m, and argument x. The library provides overloads of std::assoc_legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/assoc_legendre)
  long double assoc_legendrel(unsigned int n, unsigned int m, long double x);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  float atan(float num);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  /*floating-point-type*/ atan(/*floating-point-type*/ num);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  /*deduced-simd-t*/<V> atan(const V& v_num);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  double atan(Integer num);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  float atan2(float y, float x);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  /*floating-point-type*/ atan2(/*floating-point-type*/ y, /*floating-point-type*/ x);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  /*math-common-simd-t*/<V0, V1> atan2(const V0& v_y, const V1& v_x);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  double atan2(Integer y, Integer x);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  float atan2f(float y, float x);
  /// 1-3) Computes the arc tangent of y / x using the signs of arguments to determine the correct quadrant. The library provides overloads of std::atan2 for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan2)
  long double atan2l(long double y, long double x);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  float atanf(float num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  float atanh(float num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  /*floating-point-type*/ atanh(/*floating-point-type*/ num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  /*deduced-simd-t*/<V> atanh(const V& v_num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  double atanh(Integer num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  float atanhf(float num);
  /// 1-3) Computes the inverse hyperbolic tangent of num. The library provides overloads of std::atanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atanh)
  long double atanhl(long double num);
  /// 1-3) Computes the principal value of the arc tangent of num. The library provides overloads of std::atan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/atan)
  long double atanl(long double num);
  /// 1-3) Computes the Beta function of x and y. The library provides overloads of std::beta for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/beta)
  float beta(float x, float y);
  /// 1-3) Computes the Beta function of x and y. The library provides overloads of std::beta for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/beta)
  /* floating-point-type */ beta(/* floating-point-type */ x, /* floating-point-type */ y);
  /// 1-3) Computes the Beta function of x and y. The library provides overloads of std::beta for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/beta)
  /* common-floating-point-type */ beta(Arithmetic1 x, Arithmetic2 y);
  /// 1-3) Computes the Beta function of x and y. The library provides overloads of std::beta for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/beta)
  float betaf(float x, float y);
  /// 1-3) Computes the Beta function of x and y. The library provides overloads of std::beta for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/beta)
  long double betal(long double x, long double y);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  float cbrt(float num);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  /*floating-point-type*/ cbrt(/*floating-point-type*/ num);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  /*deduced-simd-t*/<V> cbrt(const V& v_num);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  double cbrt(Integer num);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  float cbrtf(float num);
  /// 1-3) Computes the cube root of num. The library provides overloads of std::cbrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cbrt)
  long double cbrtl(long double num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  float ceil(float num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  /*floating-point-type*/ ceil(/*floating-point-type*/ num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  /*deduced-simd-t*/<V> ceil(const V& v_num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  double ceil(Integer num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  float ceilf(float num);
  /// 1-3) Computes the least integer value not less than num. The library provides overloads of std::ceil for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ceil)
  long double ceill(long double num);
  /// 1-3) Computes the complete elliptic integral of the first kind of k. The library provides overloads of std::comp_ellint_1 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_1)
  double comp_ellint_1(double k);
  /// 1-3) Computes the complete elliptic integral of the first kind of k. The library provides overloads of std::comp_ellint_1 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_1)
  /* floating-point-type */ comp_ellint_1(/* floating-point-type */ k);
  /// 1-3) Computes the complete elliptic integral of the first kind of k. The library provides overloads of std::comp_ellint_1 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_1)
  double comp_ellint_1(Integer k);
  /// 1-3) Computes the complete elliptic integral of the first kind of k. The library provides overloads of std::comp_ellint_1 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_1)
  float comp_ellint_1f(float k);
  /// 1-3) Computes the complete elliptic integral of the first kind of k. The library provides overloads of std::comp_ellint_1 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_1)
  long double comp_ellint_1l(long double k);
  /// 1-3) Computes the complete elliptic integral of the second kind of k. The library provides overloads of std::comp_ellint_2 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_2)
  float comp_ellint_2(float k);
  /// 1-3) Computes the complete elliptic integral of the second kind of k. The library provides overloads of std::comp_ellint_2 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_2)
  /* floating-point-type */ comp_ellint_2(/* floating-point-type */ k);
  /// 1-3) Computes the complete elliptic integral of the second kind of k. The library provides overloads of std::comp_ellint_2 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_2)
  double comp_ellint_2(Integer k);
  /// 1-3) Computes the complete elliptic integral of the second kind of k. The library provides overloads of std::comp_ellint_2 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_2)
  float comp_ellint_2f(float k);
  /// 1-3) Computes the complete elliptic integral of the second kind of k. The library provides overloads of std::comp_ellint_2 for all cv-unqualified floating-point types as the type of the parameter k.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_2)
  long double comp_ellint_2l(long double k);
  /// 1-3) Computes the complete elliptic integral of the third kind of the arguments k and nu. The library provides overloads of std::comp_ellint_3 for all cv-unqualified floating-point types as the type of the parameters k and nu.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_3)
  float comp_ellint_3(float k, float nu);
  /// 1-3) Computes the complete elliptic integral of the third kind of the arguments k and nu. The library provides overloads of std::comp_ellint_3 for all cv-unqualified floating-point types as the type of the parameters k and nu.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_3)
  /* floating-point-type */ comp_ellint_3(/* floating-point-type */ k, /* floating-point-type */ nu);
  /// 1-3) Computes the complete elliptic integral of the third kind of the arguments k and nu. The library provides overloads of std::comp_ellint_3 for all cv-unqualified floating-point types as the type of the parameters k and nu.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_3)
  /* common-floating-point-type */ comp_ellint_3(Arithmetic1 k, Arithmetic2 nu);
  /// 1-3) Computes the complete elliptic integral of the third kind of the arguments k and nu. The library provides overloads of std::comp_ellint_3 for all cv-unqualified floating-point types as the type of the parameters k and nu.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_3)
  float comp_ellint_3f(float k, float nu);
  /// 1-3) Computes the complete elliptic integral of the third kind of the arguments k and nu. The library provides overloads of std::comp_ellint_3 for all cv-unqualified floating-point types as the type of the parameters k and nu.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/comp_ellint_3)
  long double comp_ellint_3l(long double k, long double nu);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  float copysign(float mag, float sgn);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  /*floating-point-type*/ copysign(/*floating-point-type*/ mag, /*floating-point-type*/ sgn);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  /*math-common-simd-t*/<V0, V1> copysign(const V0& v_mag, const V1& v_sgn);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  double copysign(Integer mag, Integer sgn);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  float copysignf(float mag, float sgn);
  /// 1-3) Composes a floating point value with the magnitude of mag and the sign of sgn. The library provides overloads of std::copysign for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/copysign)
  long double copysignl(long double mag, long double sgn);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  float cos(float num);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  /*floating-point-type*/ cos(/*floating-point-type*/ num);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  /*deduced-simd-t*/<V> cos(const V& v_num);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  double cos(Integer num);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  float cosf(float num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  float cosh(float num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  /*floating-point-type*/ cosh(/*floating-point-type*/ num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  /*deduced-simd-t*/<V> cosh(const V& v_num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  double cosh(Integer num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  float coshf(float num);
  /// 1-3) Computes the hyperbolic cosine of num. The library provides overloads of std::cosh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cosh)
  long double coshl(long double num);
  /// 1-3) Computes the cosine of num (measured in radians). The library provides overloads of std::cos for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/cos)
  long double cosl(long double num);
  /// 1-3) Computes the regular modified cylindrical Bessel function of nu and x. The library provides overloads of std::cyl_bessel_i for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_i)
  float cyl_bessel_i(float nu, float x);
  /// 1-3) Computes the regular modified cylindrical Bessel function of nu and x. The library provides overloads of std::cyl_bessel_i for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_i)
  /* floating-point-type */ cyl_bessel_i(/* floating-point-type */ nu, /* floating-point-type */ x);
  /// 1-3) Computes the regular modified cylindrical Bessel function of nu and x. The library provides overloads of std::cyl_bessel_i for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_i)
  /* common-floating-point-type */ cyl_bessel_i(Arithmetic1 nu, Arithmetic2 x);
  /// 1-3) Computes the regular modified cylindrical Bessel function of nu and x. The library provides overloads of std::cyl_bessel_i for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_i)
  float cyl_bessel_if(float nu, float x);
  /// 1-3) Computes the regular modified cylindrical Bessel function of nu and x. The library provides overloads of std::cyl_bessel_i for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_i)
  long double cyl_bessel_il(long double nu, long double x);
  /// Computes the cylindrical Bessel function of the first kind of nu and x. The library provides overloads of std::cyl_bessel_j for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_j)
  float cyl_bessel_j(float nu, float x);
  /// Computes the cylindrical Bessel function of the first kind of nu and x. The library provides overloads of std::cyl_bessel_j for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_j)
  /* common-floating-point-type */ cyl_bessel_j(Arithmetic1 nu, Arithmetic2 x);
  /// Computes the cylindrical Bessel function of the first kind of nu and x. The library provides overloads of std::cyl_bessel_j for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_j)
  float cyl_bessel_jf(float nu, float x);
  /// Computes the cylindrical Bessel function of the first kind of nu and x. The library provides overloads of std::cyl_bessel_j for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_j)
  long double cyl_bessel_jl(long double nu, long double x);
  /// 1-3) Computes the irregular modified cylindrical Bessel function (also known as modified Bessel function of the second kind) of nu and x. The library provides overloads of std::cyl_bessel_k for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_k)
  float cyl_bessel_k(float nu, float x);
  /// 1-3) Computes the irregular modified cylindrical Bessel function (also known as modified Bessel function of the second kind) of nu and x. The library provides overloads of std::cyl_bessel_k for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_k)
  /* floating-point-type */ cyl_bessel_k(/* floating-point-type */ nu, /* floating-point-type */ x);
  /// 1-3) Computes the irregular modified cylindrical Bessel function (also known as modified Bessel function of the second kind) of nu and x. The library provides overloads of std::cyl_bessel_k for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_k)
  /* common-floating-point-type */ cyl_bessel_k(Arithmetic1 nu, Arithmetic2 x);
  /// 1-3) Computes the irregular modified cylindrical Bessel function (also known as modified Bessel function of the second kind) of nu and x. The library provides overloads of std::cyl_bessel_k for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_k)
  float cyl_bessel_kf(float nu, float x);
  /// 1-3) Computes the irregular modified cylindrical Bessel function (also known as modified Bessel function of the second kind) of nu and x. The library provides overloads of std::cyl_bessel_k for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_bessel_k)
  long double cyl_bessel_kl(long double nu, long double x);
  /// 1-3) Computes the cylindrical Neumann function (also known as Bessel function of the second kind or Weber function) of nu and x. The library provides overloads of std::cyl_neumann for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_neumann)
  float cyl_neumann(float nu, float x);
  /// 1-3) Computes the cylindrical Neumann function (also known as Bessel function of the second kind or Weber function) of nu and x. The library provides overloads of std::cyl_neumann for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_neumann)
  /* floating-point-type */ cyl_neumann(/* floating-point-type */ nu, /* floating-point-type */ x);
  /// 1-3) Computes the cylindrical Neumann function (also known as Bessel function of the second kind or Weber function) of nu and x. The library provides overloads of std::cyl_neumann for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_neumann)
  /* common-floating-point-type */ cyl_neumann(Arithmetic1 nu, Arithmetic2 x);
  /// 1-3) Computes the cylindrical Neumann function (also known as Bessel function of the second kind or Weber function) of nu and x. The library provides overloads of std::cyl_neumann for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_neumann)
  float cyl_neumannf(float nu, float x);
  /// 1-3) Computes the cylindrical Neumann function (also known as Bessel function of the second kind or Weber function) of nu and x. The library provides overloads of std::cyl_neumann for all cv-unqualified floating-point types as the type of the parameters nu and x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/cyl_neumann)
  long double cyl_neumannl(long double nu, long double x);
  /// Include `<cmath>` to use `std::double_t`.
  class double_t;
  /// 1-3) Computes the incomplete elliptic integral of the first kind of k and phi. The library provides overloads of std::ellint_1 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_1)
  float ellint_1(float k, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the first kind of k and phi. The library provides overloads of std::ellint_1 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_1)
  /* floating-point-type */ ellint_1(/* floating-point-type */ k, /* floating-point-type */ phi);
  /// 1-3) Computes the incomplete elliptic integral of the first kind of k and phi. The library provides overloads of std::ellint_1 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_1)
  /* common-floating-point-type */ ellint_1(Arithmetic1 k, Arithmetic2 phi);
  /// 1-3) Computes the incomplete elliptic integral of the first kind of k and phi. The library provides overloads of std::ellint_1 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_1)
  float ellint_1f(float k, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the first kind of k and phi. The library provides overloads of std::ellint_1 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_1)
  long double ellint_1l(long double k, long double phi);
  /// 1-3) Computes the incomplete elliptic integral of the second kind of k and phi. The library provides overloads of std::ellint_2 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_2)
  float ellint_2(float k, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the second kind of k and phi. The library provides overloads of std::ellint_2 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_2)
  /* floating-point-type */ ellint_2(/* floating-point-type */ k, /* floating-point-type */ phi);
  /// 1-3) Computes the incomplete elliptic integral of the second kind of k and phi. The library provides overloads of std::ellint_2 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_2)
  /* common-floating-point-type */ ellint_2(Arithmetic1 k, Arithmetic2 phi);
  /// 1-3) Computes the incomplete elliptic integral of the second kind of k and phi. The library provides overloads of std::ellint_2 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_2)
  float ellint_2f(float k, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the second kind of k and phi. The library provides overloads of std::ellint_2 for all cv-unqualified floating-point types as the type of the parameters k and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_2)
  long double ellint_2l(long double k, long double phi);
  /// 1-3) Computes the incomplete elliptic integral of the third kind of k, nu, and phi. The library provides overloads of std::ellint_3 for all cv-unqualified floating-point types as the type of the parameters k, nu and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_3)
  float ellint_3(float k, float nu, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the third kind of k, nu, and phi. The library provides overloads of std::ellint_3 for all cv-unqualified floating-point types as the type of the parameters k, nu and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_3)
  /* floating-point-type */ ellint_3(/* floating-point-type */ k, /* floating-point-type */ nu, /* floating-point-type */ phi);
  /// 1-3) Computes the incomplete elliptic integral of the third kind of k, nu, and phi. The library provides overloads of std::ellint_3 for all cv-unqualified floating-point types as the type of the parameters k, nu and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_3)
  /* common-floating-point-type */ ellint_3(Arithmetic1 k, Arithmetic2 nu, Arithmetic3 phi);
  /// 1-3) Computes the incomplete elliptic integral of the third kind of k, nu, and phi. The library provides overloads of std::ellint_3 for all cv-unqualified floating-point types as the type of the parameters k, nu and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_3)
  float ellint_3f(float k, float nu, float phi);
  /// 1-3) Computes the incomplete elliptic integral of the third kind of k, nu, and phi. The library provides overloads of std::ellint_3 for all cv-unqualified floating-point types as the type of the parameters k, nu and phi.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/ellint_3)
  long double ellint_3l(long double k, long double nu, long double phi);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  float erf(float num);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  /*floating-point-type*/ erf(/*floating-point-type*/ num);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  /*deduced-simd-t*/<V> erf(const V& v_num);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  double erf(Integer num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  float erfc(float num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  /*floating-point-type*/ erfc(/*floating-point-type*/ num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  /*deduced-simd-t*/<V> erfc(const V& v_num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  double erfc(Integer num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  float erfcf(float num);
  /// 1-3) Computes the complementary error function of num, that is 1.0 - std::erf(num), but without loss of precision for large num. The library provides overloads of std::erfc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erfc)
  long double erfcl(long double num);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  float erff(float num);
  /// 1-3) Computes the error function of num. The library provides overloads of std::erf for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/erf)
  long double erfl(long double num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  float exp(float num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  /*floating-point-type*/ exp(/*floating-point-type*/ num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  /*deduced-simd-t*/<V> exp(const V& v_num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  double exp(Integer num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  float exp2(float num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  /*floating-point-type*/ exp2(/*floating-point-type*/ num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  /*deduced-simd-t*/<V> exp2(const V& v_num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  double exp2(Integer num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  float exp2f(float num);
  /// 1-3) Computes 2 raised to the given power num. The library provides overloads of std::exp2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp2)
  long double exp2l(long double num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  float expf(float num);
  /// 1-3) Computes the Exponential integral of num. The library provides overloads of std::expint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/expint)
  float expint(float num);
  /// 1-3) Computes the Exponential integral of num. The library provides overloads of std::expint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/expint)
  /* floating-point-type */ expint(/* floating-point-type */ num);
  /// 1-3) Computes the Exponential integral of num. The library provides overloads of std::expint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/expint)
  double expint(Integer num);
  /// 1-3) Computes the Exponential integral of num. The library provides overloads of std::expint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/expint)
  float expintf(float num);
  /// 1-3) Computes the Exponential integral of num. The library provides overloads of std::expint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/expint)
  long double expintl(long double num);
  /// 1-3) Computes e (Euler's number, 2.7182818...) raised to the given power num. The library provides overloads of std::exp for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/exp)
  long double expl(long double num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  float expm1(float num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  /*floating-point-type*/ expm1(/*floating-point-type*/ num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  /*deduced-simd-t*/<V> expm1(const V& v_num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  double expm1(Integer num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  float expm1f(float num);
  /// 1-3) Computes the e (Euler's number, 2.7182818...) raised to the given power num, minus 1.0. This function is more accurate than the expression std::exp(num) - 1.0 if num is close to zero. The library provides overloads of std::expm1 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/expm1)
  long double expm1l(long double num);
  /// 1-4) Computes the absolute value of the floating-point value num. The library provides overloads of std::abs and std::fabs for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fabs)
  float fabs(float num);
  /// 1-4) Computes the absolute value of the floating-point value num. The library provides overloads of std::abs and std::fabs for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fabs)
  /* floating-point-type */ fabs(/* floating-point-type */ num);
  /// 1-4) Computes the absolute value of the floating-point value num. The library provides overloads of std::abs and std::fabs for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fabs)
  double fabs(Integer num);
  /// 1-4) Computes the absolute value of the floating-point value num. The library provides overloads of std::abs and std::fabs for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fabs)
  float fabsf(float num);
  /// 1-4) Computes the absolute value of the floating-point value num. The library provides overloads of std::abs and std::fabs for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fabs)
  long double fabsl(long double num);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  float fdim(float x, float y);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  /*floating-point-type*/ fdim(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  /*math-common-simd-t*/<V0, V1> fdim(const V0& v_x, const V1& v_y);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  double fdim(Integer x, Integer y);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  float fdimf(float x, float y);
  /// 1-3) Returns the positive difference between x and y, that is, if x > y, returns x - y, otherwise (i.e. if x <= y) returns +0. The library provides overloads of std::fdim for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fdim)
  long double fdiml(long double x, long double y);
  /// Include `<cmath>` to use `std::float_t`.
  class float_t;
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  float floor(float num);
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  /*floating-point-type*/ floor(/*floating-point-type*/ num);
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  /*deduced-simd-t*/<V> floor(const V& v_num);
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  double floor(Integer num);
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  float floorf(float num);
  /// 1-3) Computes the largest integer value not greater than num. The library provides overloads of std::floor for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/floor)
  long double floorl(long double num);
  /// 1-3) Computes x * y + z as if to infinite precision and rounded only once to fit the result type. The library provides overloads of std::fma for all cv-unqualified floating-point types as the type of the parameters x, y and z.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fma)
  float fma(float x, float y, float z);
  /// 1-3) Computes x * y + z as if to infinite precision and rounded only once to fit the result type. The library provides overloads of std::fma for all cv-unqualified floating-point types as the type of the parameters x, y and z.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fma)
  /* floating-point-type */ fma(/* floating-point-type */ x, /* floating-point-type */ y, /* floating-point-type */ z);
  /// 1-3) Computes x * y + z as if to infinite precision and rounded only once to fit the result type. The library provides overloads of std::fma for all cv-unqualified floating-point types as the type of the parameters x, y and z.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fma)
  /* common-floating-point-type */ fma(Arithmetic1 x, Arithmetic2 y, Arithmetic3 z);
  /// 1-3) Computes x * y + z as if to infinite precision and rounded only once to fit the result type. The library provides overloads of std::fma for all cv-unqualified floating-point types as the type of the parameters x, y and z.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fma)
  float fmaf(float x, float y, float z);
  /// 1-3) Computes x * y + z as if to infinite precision and rounded only once to fit the result type. The library provides overloads of std::fma for all cv-unqualified floating-point types as the type of the parameters x, y and z.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fma)
  long double fmal(long double x, long double y, long double z);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  float fmax(float x, float y);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  /*floating-point-type*/ fmax(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  /*math-common-simd-t*/<V0, V1> fmax(const V0& v_x, const V1& v_y);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  double fmax(Integer x, Integer y);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  float fmaxf(float x, float y);
  /// 1-3) Returns the larger of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmax for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmax)
  long double fmaxl(long double x, long double y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  float fmin(float x, float y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  /*floating-point-type*/ fmin(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  /*math-common-simd-t*/<V0, V1> fmin(const V0& v_x, const V1& v_y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  double fmin(Integer x, Integer y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  float fminf(float x, float y);
  /// 1-3) Returns the smaller of two floating point arguments, treating NaNs as missing data (between a NaN and a numeric value, the numeric value is chosen). The library provides overloads of std::fmin for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmin)
  long double fminl(long double x, long double y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  float fmod(float x, float y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  /*floating-point-type*/ fmod(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  /*math-common-simd-t*/<V0, V1> fmod(const V0& v_x, const V1& v_y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  double fmod(Integer x, Integer y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  float fmodf(float x, float y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y. The library provides overloads of std::fmod for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fmod)
  long double fmodl(long double x, long double y);
  /// Categorizes floating point value num into the following categories: zero, subnormal, normal, infinite, NAN, or implementation-defined category. The library provides overloads of std::fpclassify for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fpclassify)
  int fpclassify(float num);
  /// Categorizes floating point value num into the following categories: zero, subnormal, normal, infinite, NAN, or implementation-defined category. The library provides overloads of std::fpclassify for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fpclassify)
  int fpclassify(/* floating-point-type */ num);
  /// Categorizes floating point value num into the following categories: zero, subnormal, normal, infinite, NAN, or implementation-defined category. The library provides overloads of std::fpclassify for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/fpclassify)
  int fpclassify(Integer num);
  /// 1-3) Decomposes given floating point value num into a normalized fraction and an integral exponent of two. The library provides overloads of std::frexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/frexp)
  float frexp(float num, int* exp);
  /// 1-3) Decomposes given floating point value num into a normalized fraction and an integral exponent of two. The library provides overloads of std::frexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/frexp)
  /* floating-point-type */ frexp(/* floating-point-type */ num, int* exp);
  /// 1-3) Decomposes given floating point value num into a normalized fraction and an integral exponent of two. The library provides overloads of std::frexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/frexp)
  double frexp(Integer num, int* exp);
  /// 1-3) Decomposes given floating point value num into a normalized fraction and an integral exponent of two. The library provides overloads of std::frexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/frexp)
  float frexpf(float num, int* exp);
  /// 1-3) Decomposes given floating point value num into a normalized fraction and an integral exponent of two. The library provides overloads of std::frexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/frexp)
  long double frexpl(long double num, int* exp);
  /// 1-3) Computes the (physicist's) Hermite polynomials of the degree n and argument x. The library provides overloads of std::hermite for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/hermite)
  double hermite(unsigned int n, double x);
  /// 1-3) Computes the (physicist's) Hermite polynomials of the degree n and argument x. The library provides overloads of std::hermite for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/hermite)
  /* floating-point-type */ hermite(unsigned int n, /* floating-point-type */ x);
  /// 1-3) Computes the (physicist's) Hermite polynomials of the degree n and argument x. The library provides overloads of std::hermite for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/hermite)
  double hermite(unsigned int n, Integer x);
  /// 1-3) Computes the (physicist's) Hermite polynomials of the degree n and argument x. The library provides overloads of std::hermite for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/hermite)
  float hermitef(unsigned int n, float x);
  /// 1-3) Computes the (physicist's) Hermite polynomials of the degree n and argument x. The library provides overloads of std::hermite for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/hermite)
  long double hermitel(unsigned int n, long double x);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  float hypot(float x, float y);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  /*floating-point-type*/ hypot(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  float hypot(float x, float y, float z);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  /*floating-point-type*/ hypot(/*floating-point-type*/ x, /*floating-point-type*/ y, /*floating-point-type*/ z);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  /*common-floating-point-type*/ hypot(Arithmetic1 x, Arithmetic2 y);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  /*common-floating-point-type*/ hypot(Arithmetic1 x, Arithmetic2 y, Arithmetic3 z);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  float hypotf(float x, float y);
  /// 1-3) Computes the square root of the sum of the squares of x and y, without undue overflow or underflow at intermediate stages of the computation.The library provides overloads of std::hypot for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/hypot)
  long double hypotl(long double x, long double y);
  /// 1-3) Extracts the value of the unbiased exponent from the floating-point argument num, and returns it as a signed integer value. The library provides overloads of std::ilogb for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ilogb)
  int ilogb(float num);
  /// 1-3) Extracts the value of the unbiased exponent from the floating-point argument num, and returns it as a signed integer value. The library provides overloads of std::ilogb for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ilogb)
  int ilogb(/* floating-point-type */ num);
  /// 1-3) Extracts the value of the unbiased exponent from the floating-point argument num, and returns it as a signed integer value. The library provides overloads of std::ilogb for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ilogb)
  int ilogb(Integer num);
  /// 1-3) Extracts the value of the unbiased exponent from the floating-point argument num, and returns it as a signed integer value. The library provides overloads of std::ilogb for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ilogb)
  int ilogbf(float num);
  /// 1-3) Extracts the value of the unbiased exponent from the floating-point argument num, and returns it as a signed integer value. The library provides overloads of std::ilogb for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ilogb)
  int ilogbl(long double num);
  /// Determines if the given floating point number num has finite value i.e. it is normal, subnormal or zero, but not infinite or NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isfinite)
  bool isfinite(float num);
  /// Determines if the given floating point number num has finite value i.e. it is normal, subnormal or zero, but not infinite or NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isfinite)
  bool isfinite(/*floating-point-type*/ num);
  /// Determines if the given floating point number num has finite value i.e. it is normal, subnormal or zero, but not infinite or NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isfinite)
  typename /*deduced-simd-t*/<V>::mask_type isfinite(const V& v_num);
  /// Determines if the given floating point number num has finite value i.e. it is normal, subnormal or zero, but not infinite or NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isfinite)
  bool isfinite(Integer num);
  /// Determines if the floating point number x is greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreater)
  bool isgreater(float x, float y);
  /// Determines if the floating point number x is greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreater)
  bool isgreater(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point number x is greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreater)
  bool isgreater(Arithmetic1 x, Arithmetic2 y);
  /// Determines if the floating point number x is greater than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreaterequal)
  bool isgreaterequal(float x, float y);
  /// Determines if the floating point number x is greater than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreaterequal)
  bool isgreaterequal(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point number x is greater than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isgreaterequal)
  bool isgreaterequal(Arithmetic1 x, Arithmetic2 y);
  /// Determines if the given floating-point number num is a positive or negative infinity. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isinf)
  bool isinf(float num);
  /// Determines if the given floating-point number num is a positive or negative infinity. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isinf)
  bool isinf(/*floating-point-type*/ num);
  /// Determines if the given floating-point number num is a positive or negative infinity. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isinf)
  typename /*deduced-simd-t*/<V>::mask_type isinf(const V& v_num);
  /// Determines if the given floating-point number num is a positive or negative infinity. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isinf)
  bool isinf(Integer num);
  /// Determines if the floating point number x is less than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isless)
  bool isless(float x, float y);
  /// Determines if the floating point number x is less than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isless)
  bool isless(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point number x is less than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isless)
  bool isless(Arithmetic1 x, Arithmetic2 y);
  /// Determines if the floating point number x is less than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessequal)
  bool islessequal(float x, float y);
  /// Determines if the floating point number x is less than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessequal)
  bool islessequal(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point number x is less than or equal to the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessequal)
  bool islessequal(Arithmetic1 x, Arithmetic2 y);
  /// Determines if the floating point number x is less than or greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessgreater)
  bool islessgreater(float x, float y);
  /// Determines if the floating point number x is less than or greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessgreater)
  bool islessgreater(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point number x is less than or greater than the floating-point number y, without setting floating-point exceptions. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/islessgreater)
  bool islessgreater(Arithmetic1 x, Arithmetic2 y);
  /// Determines if the given floating point number num is a not-a-number (NaN) value. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnan)
  bool isnan(float num);
  /// Determines if the given floating point number num is a not-a-number (NaN) value. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnan)
  bool isnan(/*floating-point-type*/ num);
  /// Determines if the given floating point number num is a not-a-number (NaN) value. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnan)
  typename /*deduced-simd-t*/<V>::mask_type isnan(const V& v_num);
  /// Determines if the given floating point number num is a not-a-number (NaN) value. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnan)
  bool isnan(Integer num);
  /// Determines if the given floating point number num is normal, i.e. is neither zero, subnormal, infinite, nor NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnormal)
  bool isnormal(float num);
  /// Determines if the given floating point number num is normal, i.e. is neither zero, subnormal, infinite, nor NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnormal)
  bool isnormal(/*floating-point-type*/ num);
  /// Determines if the given floating point number num is normal, i.e. is neither zero, subnormal, infinite, nor NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnormal)
  typename /*deduced-simd-t*/<V>::mask_type isnormal(const V& v_num);
  /// Determines if the given floating point number num is normal, i.e. is neither zero, subnormal, infinite, nor NaN. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isnormal)
  bool isnormal(Integer num);
  /// Determines if the floating point numbers x and y are unordered, that is, one or both are NaN and thus cannot be meaningfully compared with each other. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isunordered)
  bool isunordered(float x, float y);
  /// Determines if the floating point numbers x and y are unordered, that is, one or both are NaN and thus cannot be meaningfully compared with each other. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isunordered)
  bool isunordered(/* floating-point-type */ x, /* floating-point-type */ y);
  /// Determines if the floating point numbers x and y are unordered, that is, one or both are NaN and thus cannot be meaningfully compared with each other. The library provides overloads for all cv-unqualified floating-point types as the type of the parameters x and y.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/isunordered)
  bool isunordered(Arithmetic1 x, Arithmetic2 y);
  /// 1-3) Computes the non-associated Laguerre polynomials of the degree n and argument x. The library provides overloads of std::laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/laguerre)
  float laguerre(unsigned int n, float x);
  /// 1-3) Computes the non-associated Laguerre polynomials of the degree n and argument x. The library provides overloads of std::laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/laguerre)
  /* floating-point-type */ laguerre(unsigned int n, /* floating-point-type */ x);
  /// 1-3) Computes the non-associated Laguerre polynomials of the degree n and argument x. The library provides overloads of std::laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/laguerre)
  double laguerre(unsigned int n, Integer x);
  /// 1-3) Computes the non-associated Laguerre polynomials of the degree n and argument x. The library provides overloads of std::laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/laguerre)
  float laguerref(unsigned int n, float x);
  /// 1-3) Computes the non-associated Laguerre polynomials of the degree n and argument x. The library provides overloads of std::laguerre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/laguerre)
  long double laguerrel(unsigned int n, long double x);
  /// 1-3) Multiplies a floating point value num by the number 2 raised to the exp power. The library provides overloads of std::ldexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ldexp)
  float ldexp(float num, int exp);
  /// 1-3) Multiplies a floating point value num by the number 2 raised to the exp power. The library provides overloads of std::ldexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ldexp)
  /* floating-point-type */ ldexp(/* floating-point-type */ num, int exp);
  /// 1-3) Multiplies a floating point value num by the number 2 raised to the exp power. The library provides overloads of std::ldexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ldexp)
  double ldexp(Integer num, int exp);
  /// 1-3) Multiplies a floating point value num by the number 2 raised to the exp power. The library provides overloads of std::ldexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ldexp)
  float ldexpf(float num, int exp);
  /// 1-3) Multiplies a floating point value num by the number 2 raised to the exp power. The library provides overloads of std::ldexp for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/ldexp)
  long double ldexpl(long double num, int exp);
  /// 1-3) Computes the unassociated Legendre polynomials of the degree n and argument x. The library provides overloads of std::legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/legendre)
  float legendre(unsigned int n, float x);
  /// 1-3) Computes the unassociated Legendre polynomials of the degree n and argument x. The library provides overloads of std::legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/legendre)
  /* floating-point-type */ legendre(unsigned int n, /* floating-point-type */ x);
  /// 1-3) Computes the unassociated Legendre polynomials of the degree n and argument x. The library provides overloads of std::legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/legendre)
  double legendre(unsigned int n, Integer x);
  /// 1-3) Computes the unassociated Legendre polynomials of the degree n and argument x. The library provides overloads of std::legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/legendre)
  float legendref(unsigned int n, float x);
  /// 1-3) Computes the unassociated Legendre polynomials of the degree n and argument x. The library provides overloads of std::legendre for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/legendre)
  long double legendrel(unsigned int n, long double x);
  /// Computes the linear interpolation between a and b, if the parameter t is inside [​0​, 1) (the linear extrapolation otherwise), i.e. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/lerp)
  float lerp(float a, float b, float t);
  /// Computes the linear interpolation between a and b, if the parameter t is inside [​0​, 1) (the linear extrapolation otherwise), i.e. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/lerp)
  /* floating-point-type */ lerp(/* floating-point-type */ a, /* floating-point-type */ b, /* floating-point-type */ t);
  /// Computes the linear interpolation between a and b, if the parameter t is inside [​0​, 1) (the linear extrapolation otherwise), i.e. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/lerp)
  /* common-floating-point-type */ lerp(Arithmetic1 a, Arithmetic2 b, Arithmetic3 t);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  float lgamma(float num);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  /*floating-point-type*/ lgamma(/*floating-point-type*/ num);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  /*deduced-simd-t*/<V> lgamma(const V& v_num);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  double lgamma(Integer num);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  float lgammaf(float num);
  /// 1-3) Computes the natural logarithm of the absolute value of the gamma function of num. The library provides overloads of std::lgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/lgamma)
  long double lgammal(long double num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long long llrint(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long long llrint(/* floating-point-type */ num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long long llrint(Integer num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long long llrintf(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long long llrintl(long double num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long long llround(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long long llround(/* floating-point-type */ num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long long llround(Integer num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long long llroundf(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long long llroundl(long double num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  float log(float num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  /*floating-point-type*/ log(/*floating-point-type*/ num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  /*deduced-simd-t*/<V> log(const V& v_num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  double log(Integer num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  float log10(float num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  /*floating-point-type*/ log10(/*floating-point-type*/ num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  /*deduced-simd-t*/<V> log10(const V& v_num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  double log10(Integer num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  float log10f(float num);
  /// 1-3) Computes the common (base-10) logarithm of num. The library provides overloads of std::log10 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log10)
  long double log10l(long double num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  float log1p(float num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  /*floating-point-type*/ log1p(/*floating-point-type*/ num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  /*deduced-simd-t*/<V> log1p(const V& v_num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  double log1p(Integer num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  float log1pf(float num);
  /// 1-3) Computes the natural (base e) logarithm of 1 + num. This function is more precise than the expression std::log(1 + num) if num is close to zero. The library provides overloads of std::log1p for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log1p)
  long double log1pl(long double num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  float log2(float num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  /*floating-point-type*/ log2(/*floating-point-type*/ num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  /*deduced-simd-t*/<V> log2(const V& v_num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  double log2(Integer num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  float log2f(float num);
  /// 1-3) Computes the binary (base-2) logarithm of num. The library provides overloads of std::log2 for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log2)
  long double log2l(long double num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  float logb(float num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  /*floating-point-type*/ logb(/*floating-point-type*/ num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  /*deduced-simd-t*/<V> logb(const V& v_num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  double logb(Integer num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  float logbf(float num);
  /// 1-3) Extracts the value of the unbiased radix-independent exponent from the floating-point argument num, and returns it as a floating-point value. The library provides overloads of std::logb for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/logb)
  long double logbl(long double num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  float logf(float num);
  /// 1-3) Computes the natural (base e) logarithm of num. The library provides overloads of std::log for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/log)
  long double logl(long double num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long lrint(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long lrint(/* floating-point-type */ num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long lrint(Integer num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long lrintf(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long lrintl(long double num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long lround(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long lround(/* floating-point-type */ num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long lround(Integer num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long lroundf(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long lroundl(long double num);
  /// 1-3) Decomposes given floating point value num into integral and fractional parts, each having the same type and sign as num. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/modf)
  float modf(float num, float* iptr);
  /// 1-3) Decomposes given floating point value num into integral and fractional parts, each having the same type and sign as num. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/modf)
  /* floating-point-type */ modf(/* floating-point-type */ num, /* floating-point-type */* iptr);
  /// 1-3) Decomposes given floating point value num into integral and fractional parts, each having the same type and sign as num. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/modf)
  double modf(Integer num, double* iptr);
  /// 1-3) Decomposes given floating point value num into integral and fractional parts, each having the same type and sign as num. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/modf)
  float modff(float num, float* iptr);
  /// 1-3) Decomposes given floating point value num into integral and fractional parts, each having the same type and sign as num. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/modf)
  long double modfl(long double num, long double* iptr);
  /// Converts the character string arg into the corresponding quiet NaN value, as if by calling std::strtof, std::strtod, or std::strtold, respectively.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nan)
  double nan(const char* arg);
  /// Converts the character string arg into the corresponding quiet NaN value, as if by calling std::strtof, std::strtod, or std::strtold, respectively.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nan)
  float nanf(const char* arg);
  /// Converts the character string arg into the corresponding quiet NaN value, as if by calling std::strtof, std::strtod, or std::strtold, respectively.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nan)
  long double nanl(const char* arg);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  float nearbyint(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  /*floating-point-type*/ nearbyint(/*floating-point-type*/ num);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  /*deduced-simd-t*/<V> nearbyint(const V& v_num);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  double nearbyint(Integer num);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  float nearbyintf(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value in floating-point format, using the current rounding mode. The library provides overloads of std::nearbyint for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nearbyint)
  long double nearbyintl(long double num);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  float nextafter(float from, float to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  /* floating-point-type */ nextafter(/* floating-point-type */ from, /* floating-point-type */ to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  /* common-floating-point-type */ nextafter(Arithmetic1 from, Arithmetic2 to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  float nextafterf(float from, float to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  long double nextafterl(long double from, long double to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  float nexttoward(float from, long double to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  /* floating-point-type */ nexttoward(/* floating-point-type */ from, long double to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  double nexttoward(Integer from, long double to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  float nexttowardf(float from, long double to);
  /// Returns the next representable value of from in the direction of to.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/nextafter)
  long double nexttowardl(long double from, long double to);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  float pow(float base, float exp);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  /* floating-point-type */ pow(/* floating-point-type */ base, /* floating-point-type */ exp);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  float pow(float base, int exp);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  /* common-floating-point-type */ pow(Arithmetic1 base, Arithmetic2 exp);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  float powf(float base, float exp);
  /// 1-4) Computes the value of base raised to the power exp. The library provides overloads of std::pow for all cv-unqualified floating-point types as the type of the parameters base and exp.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/pow)
  long double powl(long double base, long double exp);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  float remainder(float x, float y);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  /*floating-point-type*/ remainder(/*floating-point-type*/ x, /*floating-point-type*/ y);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  /*math-common-simd-t*/<V0, V1> remainder(const V0& v_x, const V1& v_y);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  double remainder(Integer x, Integer y);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  float remainderf(float x, float y);
  /// 1-3) Computes the IEEE remainder of the floating point division operation x / y. The library provides overloads of std::remainder for all cv-unqualified floating-point types as the type of the parameters.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remainder)
  long double remainderl(long double x, long double y);
  /// 1-3) Computes the floating-point remainder of the division operation x / y as the std::remainder() function does. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remquo)
  float remquo(float x, float y, int* quo);
  /// 1-3) Computes the floating-point remainder of the division operation x / y as the std::remainder() function does. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remquo)
  /* floating-point-type */ remquo(/* floating-point-type */ x, /* floating-point-type */ y, int* quo);
  /// 1-3) Computes the floating-point remainder of the division operation x / y as the std::remainder() function does. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remquo)
  /* common-floating-point-type */ remquo(Arithmetic1 x, Arithmetic2 y, int* quo);
  /// 1-3) Computes the floating-point remainder of the division operation x / y as the std::remainder() function does. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remquo)
  float remquof(float x, float y, int* quo);
  /// 1-3) Computes the floating-point remainder of the division operation x / y as the std::remainder() function does. 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/remquo)
  long double remquol(long double x, long double y, int* quo);
  /// 1-3) Computes the Riemann zeta function of num. The library provides overloads of std::riemann_zeta for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/riemann_zeta)
  float riemann_zeta(float num);
  /// 1-3) Computes the Riemann zeta function of num. The library provides overloads of std::riemann_zeta for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/riemann_zeta)
  /* floating-point-type */ riemann_zeta(/* floating-point-type */ num);
  /// 1-3) Computes the Riemann zeta function of num. The library provides overloads of std::riemann_zeta for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/riemann_zeta)
  double riemann_zeta(Integer num);
  /// 1-3) Computes the Riemann zeta function of num. The library provides overloads of std::riemann_zeta for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/riemann_zeta)
  float riemann_zetaf(float num);
  /// 1-3) Computes the Riemann zeta function of num. The library provides overloads of std::riemann_zeta for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/riemann_zeta)
  long double riemann_zetal(long double num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  float rint(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  /* floating-point-type */ rint(/* floating-point-type */ num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  double rint(Integer num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  float rintf(float num);
  /// 1-3) Rounds the floating-point argument num to an integer value (in floating-point format), using the current rounding mode. The library provides overloads of std::rint for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/rint)
  long double rintl(long double num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  float round(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  /* floating-point-type */ round(/* floating-point-type */ num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  double round(Integer num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  float roundf(float num);
  /// 1-3) Computes the nearest integer value to num (in floating-point format), rounding halfway cases away from zero, regardless of the current rounding mode. The library provides overloads of std::round for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/round)
  long double roundl(long double num);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  float scalbln(float num, long exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  /* floating-point-type */ scalbln(/* floating-point-type */ num, long exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  double scalbln(Integer num, long exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  float scalblnf(float num, long exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  long double scalblnl(long double num, long exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  float scalbn(float num, int exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  /* floating-point-type */ scalbn(/* floating-point-type */ num, int exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  double scalbn(Integer num, int exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  float scalbnf(float num, int exp);
  /// 1-6) Multiplies a floating point value num by FLT_RADIX raised to power exp. The library provides overloads of std::scalbn and std::scalbln for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/scalbn)
  long double scalbnl(long double num, int exp);
  /// Determines if the given floating point number num is negative. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/signbit)
  bool signbit(float num);
  /// Determines if the given floating point number num is negative. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/signbit)
  bool signbit(/*floating-point-type*/ num);
  /// Determines if the given floating point number num is negative. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/signbit)
  typename /*deduced-simd-t*/<V>::mask_type signbit(const V& v_num);
  /// Determines if the given floating point number num is negative. The library provides overloads for all cv-unqualified floating-point types as the type of the parameter num.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/signbit)
  bool signbit(Integer num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  float sin(float num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  /*floating-point-type*/ sin(/*floating-point-type*/ num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  /*deduced-simd-t*/<V> sin(const V& v_num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  double sin(Integer num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  float sinf(float num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  float sinh(float num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  /*floating-point-type*/ sinh(/*floating-point-type*/ num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  /*deduced-simd-t*/<V> sinh(const V& v_num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  double sinh(Integer num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  float sinhf(float num);
  /// 1-3) Computes the hyperbolic sine of num. The library provides overloads of std::sinh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sinh)
  long double sinhl(long double num);
  /// 1-3) Computes the sine of num (measured in radians). The library provides overloads of std::sin for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sin)
  long double sinl(long double num);
  /// 1-3) Computes the spherical Bessel function of the first kind of n and x. The library provides overloads of std::sph_bessel for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_bessel)
  float sph_bessel(unsigned int n, float x);
  /// 1-3) Computes the spherical Bessel function of the first kind of n and x. The library provides overloads of std::sph_bessel for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_bessel)
  /*floating-point-type*/ sph_bessel(unsigned int n, /*floating-point-type*/ x);
  /// 1-3) Computes the spherical Bessel function of the first kind of n and x. The library provides overloads of std::sph_bessel for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_bessel)
  double sph_bessel(unsigned int n, Integer x);
  /// 1-3) Computes the spherical Bessel function of the first kind of n and x. The library provides overloads of std::sph_bessel for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_bessel)
  float sph_besself(unsigned int n, float x);
  /// 1-3) Computes the spherical Bessel function of the first kind of n and x. The library provides overloads of std::sph_bessel for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_bessel)
  long double sph_bessell(unsigned int n, long double x);
  /// 1-3) Computes the spherical associated Legendre function of degree l, order m, and polar angle theta. The library provides overloads of std::sph_legendre for all cv-unqualified floating-point types as the type of the parameter theta.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_legendre)
  float sph_legendre(unsigned l, unsigned m, float theta);
  /// 1-3) Computes the spherical associated Legendre function of degree l, order m, and polar angle theta. The library provides overloads of std::sph_legendre for all cv-unqualified floating-point types as the type of the parameter theta.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_legendre)
  /* floating-point-type */ sph_legendre(unsigned l, unsigned m, /* floating-point-type */ theta);
  /// 1-3) Computes the spherical associated Legendre function of degree l, order m, and polar angle theta. The library provides overloads of std::sph_legendre for all cv-unqualified floating-point types as the type of the parameter theta.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_legendre)
  double sph_legendre(unsigned l, unsigned m, Integer theta);
  /// 1-3) Computes the spherical associated Legendre function of degree l, order m, and polar angle theta. The library provides overloads of std::sph_legendre for all cv-unqualified floating-point types as the type of the parameter theta.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_legendre)
  float sph_legendref(unsigned l, unsigned m, float theta);
  /// 1-3) Computes the spherical associated Legendre function of degree l, order m, and polar angle theta. The library provides overloads of std::sph_legendre for all cv-unqualified floating-point types as the type of the parameter theta.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_legendre)
  long double sph_legendrel(unsigned l, unsigned m, long double theta);
  /// 1-3) Computes the spherical Bessel function of the second kind, also known as the spherical Neumann function, of n and x. The library provides overloads of std::sph_neumann for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_neumann)
  float sph_neumann(unsigned n, float x);
  /// 1-3) Computes the spherical Bessel function of the second kind, also known as the spherical Neumann function, of n and x. The library provides overloads of std::sph_neumann for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_neumann)
  /* floating-point-type */ sph_neumann(unsigned n, /* floating-point-type */ x);
  /// 1-3) Computes the spherical Bessel function of the second kind, also known as the spherical Neumann function, of n and x. The library provides overloads of std::sph_neumann for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_neumann)
  double sph_neumann(unsigned n, Integer x);
  /// 1-3) Computes the spherical Bessel function of the second kind, also known as the spherical Neumann function, of n and x. The library provides overloads of std::sph_neumann for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_neumann)
  float sph_neumannf(unsigned n, float x);
  /// 1-3) Computes the spherical Bessel function of the second kind, also known as the spherical Neumann function, of n and x. The library provides overloads of std::sph_neumann for all cv-unqualified floating-point types as the type of the parameter x.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/special_functions/sph_neumann)
  long double sph_neumannl(unsigned n, long double x);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  float sqrt(float num);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  /*floating-point-type*/ sqrt(/*floating-point-type*/ num);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  /*deduced-simd-t*/<V> sqrt(const V& v_num);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  double sqrt(Integer num);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  float sqrtf(float num);
  /// 1-3) Computes the square root of num. The library provides overloads of std::sqrt for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/sqrt)
  long double sqrtl(long double num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  float tan(float num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  /*floating-point-type*/ tan(/*floating-point-type*/ num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  /*deduced-simd-t*/<V> tan(const V& v_num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  double tan(Integer num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  float tanf(float num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  float tanh(float num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  /*floating-point-type*/ tanh(/*floating-point-type*/ num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  /*deduced-simd-t*/<V> tanh(const V& v_num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  double tanh(Integer num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  float tanhf(float num);
  /// 1-3) Computes the hyperbolic tangent of num. The library provides overloads of std::tanh for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tanh)
  long double tanhl(long double num);
  /// 1-3) Computes the tangent of num (measured in radians). The library provides overloads of std::tan for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tan)
  long double tanl(long double num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  float tgamma(float num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  /*floating-point-type*/ tgamma(/*floating-point-type*/ num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  /*deduced-simd-t*/<V> tgamma(const V& v_num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  double tgamma(Integer num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  float tgammaf(float num);
  /// 1-3) Computes the gamma function of num. The library provides overloads of std::tgamma for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/tgamma)
  long double tgammal(long double num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  float trunc(float num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  /*floating-point-type*/ trunc(/*floating-point-type*/ num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  /*deduced-simd-t*/<V> trunc(const V& v_num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  double trunc(Integer num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  float truncf(float num);
  /// 1-3) Computes the nearest integer not greater in magnitude than num. The library provides overloads of std::trunc for all cv-unqualified floating-point types as the type of the parameter.(since C++23)
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/trunc)
  long double truncl(long double num);
}
