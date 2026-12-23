/// Qualify names in `std` after including `<iomanip>`.
namespace std {
  /// When used in an expression in >> get_money(mon, intl), parses the character input as a monetary value, as specified by the std::money_get facet of the locale currently imbued in in, and stores the value in mon.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/get_money)
  /*unspecified*/ get_money(MoneyT& mon, bool intl = false);
  /// When used in an expression in >> get_time(tmb, fmt), parses the character input as a date/time value according to format string fmt according to the std::time_get facet of the locale currently imbued in the input stream in. The resultant value is stored in a std::tm object pointed to by tmb.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/get_time)
  /*unspecified*/ get_time(std::tm* tmb, const CharT* fmt);
  /// When used in an expression out << put_money(mon, intl), converts the monetary value mon to its character representation as specified by the std::money_put facet of the locale currently imbued in out.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/put_money)
  /*unspecified*/ put_money(const MoneyT& mon, bool intl = false);
  /// When used in an expression out << put_time(tmb, fmt), converts the date and time information from a given calendar time tmb to a character string according to format string fmt, as if by calling std::strftime, std::wcsftime, or analog (depending on CharT), according to the std::time_put facet of the locale currently imbued in the output stream out.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/put_time)
  /*unspecified*/ put_time(const std::tm* tmb, const CharT* fmt);
  /// Allows insertion and extraction of quoted strings, such as the ones found in CSV or XML.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/quoted)
  /*unspecified*/ quoted(const CharT* s, CharT delim = CharT('"'), CharT escape = CharT('\\'));
  /// Allows insertion and extraction of quoted strings, such as the ones found in CSV or XML.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/quoted)
  /*unspecified*/ quoted(const std::basic_string<CharT, Traits, Allocator>& s, CharT delim = CharT('"'), CharT escape = CharT('\\'));
  /// Allows insertion and extraction of quoted strings, such as the ones found in CSV or XML.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/quoted)
  /*unspecified*/ quoted(std::basic_string_view<CharT, Traits> s, CharT delim = CharT('"'), CharT escape = CharT('\\'));
  /// Allows insertion and extraction of quoted strings, such as the ones found in CSV or XML.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/quoted)
  /*unspecified*/ quoted(std::basic_string<CharT, Traits, Allocator>& s, CharT delim=CharT('"'), CharT escape=CharT('\\'));
  /// When used in an expression out << resetiosflags(mask) or in >> resetiosflags(mask), clears all format flags of the stream out or in as specified by the mask.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/resetiosflags)
  /*unspecified*/ resetiosflags(std::ios_base::fmtflags mask);
  /// Sets the numeric base of the stream. When used in an expression out << setbase(base) or in >> setbase(base), changes the basefield flag of the stream out or in, depending on the value of base:
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/setbase)
  /*unspecified*/ setbase(int base);
  /// When used in an expression out << setfill(c) sets the fill character of the stream out to c.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/setfill)
  /*unspecified*/ setfill(CharT c);
  /// When used in an expression out << setiosflags(mask) or in >> setiosflags(mask), sets all format flags of the stream out or in as specified by the mask.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/setiosflags)
  /*unspecified*/ setiosflags(std::ios_base::fmtflags mask);
  /// When used in an expression out << setprecision(n) or in >> setprecision(n), sets the precision parameter of the stream out or in to exactly n.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/setprecision)
  /*unspecified*/ setprecision(int n);
  /// When used in an expression out << std::setw(n) or in >> std::setw(n), sets the width parameter of the stream out or in to exactly n.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/manip/setw)
  /* unspecified */ setw(int n);
}
