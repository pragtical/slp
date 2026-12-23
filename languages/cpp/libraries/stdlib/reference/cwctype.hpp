/// Qualify names in `std` after including `<cwctype>`.
namespace std {
  /// Checks if the given wide character is an alphanumeric character, i.e. either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz) or any alphanumeric character specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswalnum)
  int iswalnum(std::wint_t ch);
  /// Checks if the given wide character is an alphabetic character, i.e. either an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz) or any alphabetic character specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswalpha)
  int iswalpha(std::wint_t ch);
  /// Checks if the given wide character is classified as blank character (that is, a whitespace character used to separate words in a sentence) by the current C locale. In the default C locale, only space (0x20) and horizontal tab (0x09) are blank characters.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswblank)
  int iswblank(std::wint_t ch);
  /// Checks if the given wide character is a control character, i.e. codes 0x00-0x1F and 0x7F and any control characters specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswcntrl)
  int iswcntrl(std::wint_t ch);
  /// Classifies the wide character wc using the current C locale's LC_CTYPE category identified by desc.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswctype)
  int iswctype(std::wint_t wc, std::wctype_t desc);
  /// Checks if the given wide character corresponds (if narrowed) to one of the ten decimal digit characters 0123456789.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswdigit)
  int iswdigit(wint_t ch);
  /// Checks if the given wide character has a graphical representation, i.e. it is either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz), a punctuation character (!"#$%&'()*+,-./:;<=>?@[\]^_`{|}~) or any graphical character specific to the current C locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswgraph)
  int iswgraph(std::wint_t ch);
  /// Checks if the given wide character is a lowercase letter, i.e. one of abcdefghijklmnopqrstuvwxyz or any lowercase letter specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswlower)
  int iswlower(std::wint_t ch);
  /// Checks if the given wide character can be printed, i.e. it is either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz), a punctuation character (!"#$%&'()*+,-./:;<=>?@[\]^_`{!}~), space or any printable character specific to the current C locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswprint)
  int iswprint(std::wint_t ch);
  /// Checks if the given wide character is a punctuation character, i.e. it is one of !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~ or any punctuation character specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswpunct)
  int iswpunct(std::wint_t ch);
  /// Checks if the given wide character is a wide whitespace character as classified by the currently installed C locale. In the default locale, the whitespace characters are the following:
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswspace)
  int iswspace(wint_t ch);
  /// Checks if the given wide character is an uppercase letter, i.e. one of ABCDEFGHIJKLMNOPQRSTUVWXYZ or any uppercase letter specific to the current locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswupper)
  int iswupper(std::wint_t ch);
  /// Checks if the given wide character corresponds (if narrowed) to a hexadecimal numeric character, i.e. one of 0123456789abcdefABCDEF.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/iswxdigit)
  int iswxdigit(wint_t ch);
  /// Maps the wide character ch using the current C locale's LC_CTYPE mapping category identified by desc.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/towctrans)
  std::wint_t towctrans(std::wint_t ch, std::wctrans_t desc);
  /// Converts the given wide character to lowercase, if possible.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/towlower)
  std::wint_t towlower(std::wint_t ch);
  /// Converts the given wide character to uppercase, if possible.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/towupper)
  std::wint_t towupper(std::wint_t ch);
  /// Constructs a value of type std::wctrans_t that describes a LC_CTYPE category of wide character mapping. It may be one of the standard mappings, or a locale-specific mapping, such as "tojhira" or "tojkata".
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wctrans)
  std::wctrans_t wctrans(const char* str);
  /// Include `<cwctype>` to use `std::wctrans_t`.
  class wctrans_t;
  /// Constructs a value of type std::wctype_t that describes a LC_CTYPE category of wide character classification. It may be one of the standard classification categories, or a locale-specific category, such as "jkanji".
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wctype)
  std::wctype_t wctype(const char* str);
  /// Include `<cwctype>` to use `std::wctype_t`.
  class wctype_t;
}
