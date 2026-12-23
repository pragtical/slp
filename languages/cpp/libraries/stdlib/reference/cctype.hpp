/// Qualify names in `std` after including `<cctype>`.
namespace std {
  /// Checks if the given character is classified as an alphanumeric character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isalnum)
  bool isalnum(CharT ch, const locale& loc);
  /// Checks if the given character is classified as an alphabetic character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isalpha)
  bool isalpha(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a blank character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isblank)
  bool isblank(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a control character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/iscntrl)
  bool iscntrl(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a digit by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isdigit)
  bool isdigit(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a graphic character (i.e. printable, excluding space) by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isgraph)
  bool isgraph(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a lowercase alphabetic character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/islower)
  bool islower(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a printable character (including space) by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isprint)
  bool isprint(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a punctuation character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/ispunct)
  bool ispunct(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a whitespace character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isspace)
  bool isspace(CharT ch, const locale& loc);
  /// Checks if the given character is classified as an uppercase alphabetic character by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isupper)
  bool isupper(CharT ch, const locale& loc);
  /// Checks if the given character is classified as a hexadecimal digit by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/isxdigit)
  bool isxdigit(CharT ch, const locale& loc);
  /// Converts the character ch to lowercase if possible, using the conversion rules specified by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/tolower)
  CharT tolower(CharT ch, const locale& loc);
  /// Converts the character ch to uppercase if possible, using the conversion rules specified by the given locale's std::ctype facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/toupper)
  CharT toupper(CharT ch, const locale& loc);
}
