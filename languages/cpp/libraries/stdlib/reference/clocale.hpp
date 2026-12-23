/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_ALL
/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_COLLATE
/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_CTYPE
/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_MONETARY
/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_NUMERIC
/// Each of the above macro constants expand to integer constant expressions with distinct values that are suitable for use as the first argument of std::setlocale.
/// [cppreference](https://en.cppreference.com/w/cpp/locale/LC_categories)
#define LC_TIME
/// Qualify names in `std` after including `<clocale>`.
namespace std {
  /// The class std::lconv contains numeric and monetary formatting rules as defined by a C locale. 
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/lconv)
  class lconv {
  };
  /// The localeconv function obtains a pointer to a static object of type std::lconv, which represents numeric and monetary formatting rules of the current C locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/localeconv)
  std::lconv* localeconv();
  /// The setlocale function installs the specified system locale or its portion as the new C locale. The modifications remain in effect and influences the execution of all locale-sensitive C library functions until the next call to setlocale. If locale is a null pointer, setlocale queries the current C locale without modifying it.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/setlocale)
  char* setlocale(int category, const char* locale);
}
