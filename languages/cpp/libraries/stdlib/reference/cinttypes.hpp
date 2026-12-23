/// Qualify names in `std` after including `<cinttypes>`.
namespace std {
  /// Computes the absolute value of the integer number num. The behavior is undefined if the result cannot be represented by the return type.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/abs)
  std::intmax_t imaxabs(std::intmax_t num);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  std::imaxdiv_t imaxdiv(std::intmax_t x, std::intmax_t y);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  class imaxdiv_t {
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto quot;
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto rem;
  };
  /// Interprets an integer value in a byte string pointed to by nptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtoimax)
  std::intmax_t strtoimax(const char* nptr, char** endptr, int base);
  /// Interprets an integer value in a byte string pointed to by nptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtoimax)
  std::uintmax_t strtoumax(const char* nptr, char** endptr, int base);
  /// Interprets an unsigned integer value in a wide string pointed to by nptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstoimax)
  std::intmax_t wcstoimax(const wchar_t* nptr, wchar_t** endptr, int base);
  /// Interprets an unsigned integer value in a wide string pointed to by nptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstoimax)
  std::uintmax_t wcstoumax(const wchar_t* nptr, wchar_t** endptr, int base);
}
