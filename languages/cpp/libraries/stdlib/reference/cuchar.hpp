/// Qualify names in `std` after including `<cuchar>`.
namespace std {
  /// Converts a single code point from variable-length 16-bit character representation (typically, UTF-16) to a narrow multibyte character representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/c16rtomb)
  std::size_t c16rtomb(char* s, char16_t c16, std::mbstate_t* ps);
  /// Converts a UTF-32 character to its narrow multibyte representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/c32rtomb)
  std::size_t c32rtomb(char* s, char32_t c32, std::mbstate_t* ps);
  /// Converts a single code point from UTF-8 to a narrow multibyte character representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/c8rtomb)
  std::size_t c8rtomb(char* s, char8_t c8, std::mbstate_t* ps);
  /// Converts a narrow multibyte character to UTF-16 character representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbrtoc16)
  std::size_t mbrtoc16(char16_t* pc16, const char* s, std::size_t n, std::mbstate_t* ps);
  /// Converts a narrow multibyte character to its UTF-32 character representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbrtoc32)
  std::size_t mbrtoc32(char32_t* pc32, const char* s, std::size_t n, std::mbstate_t* ps);
  /// Converts a narrow multibyte character to UTF-8 encoding.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbrtoc8)
  std::size_t mbrtoc8(char8_t* pc8, const char* s, std::size_t n, std::mbstate_t* ps);
}
