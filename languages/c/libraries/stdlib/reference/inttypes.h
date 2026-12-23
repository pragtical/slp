/// Computes the absolute value of an integer number. The behavior is undefined if the result cannot be represented by the return type.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/abs)
intmax_t imaxabs(intmax_t n);

/// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/div)
imaxdiv_t imaxdiv(intmax_t x, intmax_t y);

/// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
/// [cppreference](https://en.cppreference.com/w/c/numeric/math/div)
typedef struct imaxdiv_t imaxdiv_t;

/// Interprets an integer value in a byte string pointed to by nptr.
/// [cppreference](https://en.cppreference.com/w/c/string/byte/strtoimax)
intmax_t strtoimax(const char* restrict nptr, char** restrict endptr, int base);

/// Interprets an integer value in a byte string pointed to by nptr.
/// [cppreference](https://en.cppreference.com/w/c/string/byte/strtoimax)
uintmax_t strtoumax(const char* restrict nptr, char** restrict endptr, int base);

/// Interprets an unsigned integer value in a wide string pointed to by nptr.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstoimax)
intmax_t wcstoimax(const wchar_t *restrict nptr, wchar_t **restrict endptr, int base);

/// Interprets an unsigned integer value in a wide string pointed to by nptr.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstoimax)
uintmax_t wcstoumax(const wchar_t *restrict nptr, wchar_t **restrict endptr, int base);
