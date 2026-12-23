/// Converts a single code point from its variable-length 16-bit wide character representation (typically, UTF-16) to its narrow multibyte character representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/c16rtomb)
size_t c16rtomb(char* restrict s, char16_t c16, mbstate_t* restrict ps);

/// Converts a single code point from its variable-length 32-bit wide character representation (but typically, UTF-32) to its narrow multibyte character representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/c32rtomb)
size_t c32rtomb(char* restrict s, char32_t c32, mbstate_t* restrict ps);

/// Converts a single code point from UTF-8 to a narrow multibyte character representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/c8rtomb)
size_t c8rtomb(char* restrict s, char8_t c8, mbstate_t* restrict ps);

/// Converts a single code point from its narrow multibyte character representation to its variable-length 16-bit wide character representation (typically, UTF-16).
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrtoc16)
size_t mbrtoc16(char16_t* restrict pc16, const char* restrict s, size_t n, mbstate_t* restrict ps);

/// Converts a single code point from its narrow multibyte character representation to its variable-length 32-bit wide character representation (but typically, UTF-32).
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrtoc32)
size_t mbrtoc32(char32_t restrict * pc32, const char * restrict s, size_t n, mbstate_t * restrict ps);

/// Converts a narrow multibyte character to UTF-8 encoding.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrtoc8)
size_t mbrtoc8(char8_t * restrict pc8, const char * restrict s, size_t n, mbstate_t * restrict ps);
