/// Qualify names in `std` after including `<charconv>`.
namespace std {
  /// A BitmaskType used to specify floating-point formatting for std::to_chars and std::from_chars.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/chars_format)
  class chars_format {
  };
  /// Analyzes the character sequence [first, last) for a pattern described below. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/from_chars)
  std::from_chars_result from_chars(const char* first, const char* last, /* integer-type */& value, int base = 10);
  /// Analyzes the character sequence [first, last) for a pattern described below. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/from_chars)
  std::from_chars_result from_chars(const char* first, const char* last, /* floating-point-type */& value, std::chars_format fmt = std::chars_format::general);
  /// Analyzes the character sequence [first, last) for a pattern described below. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/from_chars)
  class from_chars_result {
  };
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  std::to_chars_result to_chars(char* first, char* last, /* integer-type */ value, int base = 10);
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  std::to_chars_result to_chars(char*, char*, bool, int = 10);
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  std::to_chars_result to_chars(char* first, char* last, /* floating-point-type */ value);
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  std::to_chars_result to_chars(char* first, char* last, /* floating-point-type */ value, std::chars_format fmt);
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  std::to_chars_result to_chars(char* first, char* last, /* floating-point-type */ value, std::chars_format fmt, int precision);
  /// Converts value into a character string by successively filling the range [first, last), where [first, last) is required to be a valid range.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/to_chars)
  class to_chars_result {
  };
}
