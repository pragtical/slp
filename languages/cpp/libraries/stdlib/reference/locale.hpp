/// Qualify names in `std` after including `<locale>`.
namespace std {
  /// Class template std::codecvt encapsulates conversion of character strings, including wide and multibyte, from one encoding to another. All file I/O operations performed through std::basic_fstream<CharT> use the std::codecvt<CharT, char, std::mbstate_t> facet of the locale imbued in the stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt)
  class codecvt {
    /// Public member function, calls the member function do_always_noconv of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/always_noconv)
    public: bool always_noconv();
    /// Public member function, calls the member function do_always_noconv of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/always_noconv)
    protected: virtual bool do_always_noconv();
    /// Public member function, calls the member function do_encoding of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/encoding)
    protected: virtual int do_encoding();
    /// Public member function, calls the member function do_in of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/in)
    protected: virtual result do_in(StateT& state, const ExternT* from, const ExternT* from_end, const ExternT*& from_next, InternT* to, InternT* to_end, InternT*& to_next);
    /// Public member function, calls the member function do_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/length)
    protected: virtual int do_length(StateT& state, const ExternT* from, const ExternT* from_end, std::size_t max);
    /// Public member function, calls the member function do_max_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/max_length)
    protected: virtual int do_max_length();
    /// Public member function, calls the member function do_out of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/out)
    protected: virtual result do_out(StateT& state, const InternT* from, const InternT* from_end, const InternT*& from_next, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_unshift of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/unshift)
    protected: virtual result do_unshift(StateT& state, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_encoding of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/encoding)
    public: int encoding();
    /// Class template std::codecvt encapsulates conversion of character strings, including wide and multibyte, from one encoding to another. All file I/O operations performed through std::basic_fstream<CharT> use the std::codecvt<CharT, char, std::mbstate_t> facet of the locale imbued in the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt)
    extern auto id;
    /// Public member function, calls the member function do_in of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/in)
    public: result in(StateT& state, const ExternT* from, const ExternT* from_end, const ExternT*& from_next, InternT* to, InternT* to_end, InternT*& to_next);
    /// Public member function, calls the member function do_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/length)
    public: int length(StateT& state, const ExternT* from, const ExternT* from_end, std::size_t max);
    /// Public member function, calls the member function do_max_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/max_length)
    public: int max_length();
    /// Public member function, calls the member function do_out of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/out)
    public: result out(StateT& state, const InternT* from, const InternT* from_end, const InternT*& from_next, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_unshift of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/unshift)
    public: result unshift(StateT& state, ExternT* to, ExternT* to_end, ExternT*& to_next);
  };
  /// The class std::codecvt_base provides the conversion status constants which are inherited and used by the std::codecvt facets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_base)
  class codecvt_base {
  };
  /// std::codecvt_byname is a std::codecvt facet which encapsulates multibyte/wide character conversion rules of a locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_byname)
  class codecvt_byname {
    /// Public member function, calls the member function do_always_noconv of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/always_noconv)
    public: bool always_noconv();
    /// Public member function, calls the member function do_always_noconv of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/always_noconv)
    protected: virtual bool do_always_noconv();
    /// Public member function, calls the member function do_encoding of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/encoding)
    protected: virtual int do_encoding();
    /// Public member function, calls the member function do_in of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/in)
    protected: virtual result do_in(StateT& state, const ExternT* from, const ExternT* from_end, const ExternT*& from_next, InternT* to, InternT* to_end, InternT*& to_next);
    /// Public member function, calls the member function do_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/length)
    protected: virtual int do_length(StateT& state, const ExternT* from, const ExternT* from_end, std::size_t max);
    /// Public member function, calls the member function do_max_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/max_length)
    protected: virtual int do_max_length();
    /// Public member function, calls the member function do_out of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/out)
    protected: virtual result do_out(StateT& state, const InternT* from, const InternT* from_end, const InternT*& from_next, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_unshift of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/unshift)
    protected: virtual result do_unshift(StateT& state, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_encoding of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/encoding)
    public: int encoding();
    /// Class template std::codecvt encapsulates conversion of character strings, including wide and multibyte, from one encoding to another. All file I/O operations performed through std::basic_fstream<CharT> use the std::codecvt<CharT, char, std::mbstate_t> facet of the locale imbued in the stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt)
    extern auto id;
    /// Public member function, calls the member function do_in of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/in)
    public: result in(StateT& state, const ExternT* from, const ExternT* from_end, const ExternT*& from_next, InternT* to, InternT* to_end, InternT*& to_next);
    /// Public member function, calls the member function do_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/length)
    public: int length(StateT& state, const ExternT* from, const ExternT* from_end, std::size_t max);
    /// Public member function, calls the member function do_max_length of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/max_length)
    public: int max_length();
    /// Public member function, calls the member function do_out of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/out)
    public: result out(StateT& state, const InternT* from, const InternT* from_end, const InternT*& from_next, ExternT* to, ExternT* to_end, ExternT*& to_next);
    /// Public member function, calls the member function do_unshift of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt/unshift)
    public: result unshift(StateT& state, ExternT* to, ExternT* to_end, ExternT*& to_next);
  };
  /// Class std::collate encapsulates locale-specific collation (comparison) and hashing of strings. This facet is used by std::basic_regex and can be applied, by means of std::locale::operator(), directly to all standard algorithms that expect a string comparison predicate.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate)
  class collate {
    /// Public member function, calls the protected virtual member function do_compare of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/compare)
    public: int compare(const CharT* low1, const CharT* high1, const CharT* low2, const CharT* high2);
    /// Public member function, calls the protected virtual member function do_compare of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/compare)
    protected: virtual int do_compare(const CharT* low1, const CharT* high1, const CharT* low2, const CharT* high2);
    /// Public member function, calls the protected virtual member function do_hash of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/hash)
    protected: virtual long do_hash(const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_transform of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/transform)
    protected: virtual string_type do_transform(const CharT* low, const CharT* high);
    /// Public member function, calls the protected virtual member function do_hash of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/hash)
    public: long hash(const CharT* beg, const CharT* end);
    /// Class std::collate encapsulates locale-specific collation (comparison) and hashing of strings. This facet is used by std::basic_regex and can be applied, by means of std::locale::operator(), directly to all standard algorithms that expect a string comparison predicate.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate)
    extern auto id;
    /// Public member function, calls the protected virtual member function do_transform of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/transform)
    public: string_type transform(const CharT* low, const CharT* high);
  };
  /// std::collate_byname is a std::collate facet which encapsulates locale-specific collation (comparison) and hashing of strings. Just like std::collate, it can be imbued in std::regex and applied, by means of std::locale::operator(), directly to all standard algorithms that expect a string comparison predicate.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate_byname)
  class collate_byname {
    /// Public member function, calls the protected virtual member function do_compare of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/compare)
    public: int compare(const CharT* low1, const CharT* high1, const CharT* low2, const CharT* high2);
    /// Public member function, calls the protected virtual member function do_compare of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/compare)
    protected: virtual int do_compare(const CharT* low1, const CharT* high1, const CharT* low2, const CharT* high2);
    /// Public member function, calls the protected virtual member function do_hash of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/hash)
    protected: virtual long do_hash(const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_transform of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/transform)
    protected: virtual string_type do_transform(const CharT* low, const CharT* high);
    /// Public member function, calls the protected virtual member function do_hash of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/hash)
    public: long hash(const CharT* beg, const CharT* end);
    /// Class std::collate encapsulates locale-specific collation (comparison) and hashing of strings. This facet is used by std::basic_regex and can be applied, by means of std::locale::operator(), directly to all standard algorithms that expect a string comparison predicate.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate)
    extern auto id;
    /// Public member function, calls the protected virtual member function do_transform of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/collate/transform)
    public: string_type transform(const CharT* low, const CharT* high);
  };
  /// Class ctype encapsulates character classification features. All stream input operations performed through std::basic_istream<CharT> use the std::ctype<CharT> of the locale imbued in the stream to identify whitespace characters for input tokenization. Stream output operations apply std::ctype<CharT>::widen() to narrow-character arguments prior to output.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype)
  class ctype {
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    protected: virtual bool do_is(mask m, CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    protected: virtual const CharT* do_is(const CharT* low, const CharT* high, mask* vec);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    protected: virtual char do_narrow(CharT c, char dflt);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    protected: virtual const CharT* do_narrow(const CharT* beg, const CharT* end, char dflt, char* dst);
    /// Public member function, calls the protected virtual member function do_scan_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_is)
    protected: virtual const CharT* do_scan_is(mask m, const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_scan_not of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_not)
    protected: virtual const CharT* do_scan_not(mask m, const CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    protected: virtual CharT do_tolower(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    protected: virtual const CharT* do_tolower(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    protected: virtual CharT do_toupper(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    protected: virtual const CharT* do_toupper(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    protected: virtual CharT do_widen(char c);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    protected: virtual const char* do_widen(const char* beg, const char* end, CharT* dst);
    /// Class ctype encapsulates character classification features. All stream input operations performed through std::basic_istream<CharT> use the std::ctype<CharT> of the locale imbued in the stream to identify whitespace characters for input tokenization. Stream output operations apply std::ctype<CharT>::widen() to narrow-character arguments prior to output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype)
    extern auto id;
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    public: bool is(mask m, CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    public: const CharT* is(const CharT* low, const CharT* high, mask* vec);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    public: char narrow(CharT c, char dflt);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    public: const CharT* narrow(const CharT* beg, const CharT* end, char dflt, char* dst);
    /// Public member function, calls the protected virtual member function do_scan_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_is)
    public: const CharT* scan_is(mask m, const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_scan_not of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_not)
    public: const CharT* scan_not(mask m, const CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    public: CharT tolower(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    public: const CharT* tolower(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    public: CharT toupper(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    public: const CharT* toupper(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    public: CharT widen(char c);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    public: const char* widen(const char* beg, const char* end, CharT* dst);
  };
  /// The class std::ctype_base lists the character classification categories which are inherited by the std::ctype facets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype_base)
  class ctype_base {
  };
  /// std::ctype_byname is a std::ctype facet which encapsulates character classification rules of the locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype_byname)
  class ctype_byname {
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    protected: virtual bool do_is(mask m, CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    protected: virtual const CharT* do_is(const CharT* low, const CharT* high, mask* vec);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    protected: virtual char do_narrow(CharT c, char dflt);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    protected: virtual const CharT* do_narrow(const CharT* beg, const CharT* end, char dflt, char* dst);
    /// Public member function, calls the protected virtual member function do_scan_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_is)
    protected: virtual const CharT* do_scan_is(mask m, const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_scan_not of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_not)
    protected: virtual const CharT* do_scan_not(mask m, const CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    protected: virtual CharT do_tolower(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    protected: virtual const CharT* do_tolower(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    protected: virtual CharT do_toupper(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    protected: virtual const CharT* do_toupper(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    protected: virtual CharT do_widen(char c);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    protected: virtual const char* do_widen(const char* beg, const char* end, CharT* dst);
    /// Class ctype encapsulates character classification features. All stream input operations performed through std::basic_istream<CharT> use the std::ctype<CharT> of the locale imbued in the stream to identify whitespace characters for input tokenization. Stream output operations apply std::ctype<CharT>::widen() to narrow-character arguments prior to output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype)
    extern auto id;
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    public: bool is(mask m, CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/is)
    public: const CharT* is(const CharT* low, const CharT* high, mask* vec);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    public: char narrow(CharT c, char dflt);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_narrow overload of the most derived class. Overload (1) calls do_narrow(c, dflt), overload (2) calls do_narrow(beg, end, dflt, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/narrow)
    public: const CharT* narrow(const CharT* beg, const CharT* end, char dflt, char* dst);
    /// Public member function, calls the protected virtual member function do_scan_is of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_is)
    public: const CharT* scan_is(mask m, const CharT* beg, const CharT* end);
    /// Public member function, calls the protected virtual member function do_scan_not of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/scan_not)
    public: const CharT* scan_not(mask m, const CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    public: CharT tolower(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_tolower of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/tolower)
    public: const CharT* tolower(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    public: CharT toupper(CharT c);
    /// 1,2) Public member function, calls the protected virtual member function do_toupper of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/toupper)
    public: const CharT* toupper(CharT* beg, const CharT* end);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    public: CharT widen(char c);
    /// 1,2) Public member function, calls the corresponding protected virtual member function do_widen overload of the most derived class. Overload (1) calls do_widen(c), overload (2) calls do_widen(beg, end, dst).
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/ctype/widen)
    public: const char* widen(const char* beg, const char* end, CharT* dst);
  };
  /// Checks if the locale loc implements the facet Facet.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/has_facet)
  bool has_facet(const locale& loc);
  /// An object of class std::locale is an immutable indexed set of immutable facets. 
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/locale)
  class locale {
    /// Obtains a reference to the C++ locale that implements the classic "C" locale semantics. This locale, unlike the global locale, cannot be altered.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/locale/classic)
    static const locale& classic();
    /// Constructs a locale object which is a copy of *this except for the facet of type Facet, which is copied from other.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/locale/combine)
    locale combine(const locale& other);
    /// Replaces the global C++ locale with loc, which means all future calls to the std::locale default constructor will now return a copy of loc. 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/locale/global)
    static locale global(const locale& loc);
    /// Returns the name of the locale, which is the name by which it is known to the operating system, such as "POSIX" or "en_US.UTF8" or "English_United States.1252". If the locale is not a copy of a system-supplied locale, the string "*" is returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/locale/name)
    std::string name();
  };
  /// Class template std::messages is a standard locale facet that encapsulates retrieval of strings from message catalogs, such as the ones provided by GNU gettext or by POSIX catgets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages)
  class messages {
    /// Public member function, calls the protected virtual member function do_close of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/close)
    public: void close(catalog c);
    /// Public member function, calls the protected virtual member function do_close of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/close)
    protected: virtual void do_close(catalog c);
    /// Public member function, calls the protected virtual member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/get)
    protected: virtual string_type do_get(catalog cat, int set, int msgid, const string_type& dfault);
    /// Public member function, calls the protected virtual member function do_open of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/open)
    protected: virtual catalog do_open(const std::string& name, const std::locale& loc);
    /// Public member function, calls the protected virtual member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/get)
    public: string_type get(catalog cat, int set, int msgid, const string_type& dfault);
    /// Class template std::messages is a standard locale facet that encapsulates retrieval of strings from message catalogs, such as the ones provided by GNU gettext or by POSIX catgets.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages)
    extern auto id;
    /// Public member function, calls the protected virtual member function do_open of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/open)
    public: catalog open(const std::string& name, const std::locale& loc);
  };
  /// The class std::messages_base provides a type definition which is inherited and used by the std::messages facets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages_base)
  class messages_base {
  };
  /// std::messages_byname is a std::messages facet which encapsulates retrieval of strings from message catalogs of the locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages_byname)
  class messages_byname {
    /// Public member function, calls the protected virtual member function do_close of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/close)
    public: void close(catalog c);
    /// Public member function, calls the protected virtual member function do_close of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/close)
    protected: virtual void do_close(catalog c);
    /// Public member function, calls the protected virtual member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/get)
    protected: virtual string_type do_get(catalog cat, int set, int msgid, const string_type& dfault);
    /// Public member function, calls the protected virtual member function do_open of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/open)
    protected: virtual catalog do_open(const std::string& name, const std::locale& loc);
    /// Public member function, calls the protected virtual member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/get)
    public: string_type get(catalog cat, int set, int msgid, const string_type& dfault);
    /// Class template std::messages is a standard locale facet that encapsulates retrieval of strings from message catalogs, such as the ones provided by GNU gettext or by POSIX catgets.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages)
    extern auto id;
    /// Public member function, calls the protected virtual member function do_open of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/messages/open)
    public: catalog open(const std::string& name, const std::locale& loc);
  };
  /// The class std::money_base provides constants which are inherited and used by the std::moneypunct, std::money_get and std::money_put facets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_base)
  class money_base {
  };
  /// Class template std::money_get encapsulates the rules for parsing monetary values from character streams. The standard I/O manipulator std::get_money uses the std::money_get facet of the I/O stream's locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get)
  class money_get {
    /// Parses monetary value from an input iterator and writes the result to a long double or string.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get/get)
    protected: virtual iter_type do_get(iter_type beg, iter_type end, bool intl, std::ios_base& str, std::ios_base::iostate& err, long double& units);
    /// Parses monetary value from an input iterator and writes the result to a long double or string.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get/get)
    virtual iter_type do_get(iter_type beg, iter_type end, bool intl, std::ios_base& str, std::ios_base::iostate& err, string_type& digits);
    /// Parses monetary value from an input iterator and writes the result to a long double or string.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get/get)
    public: iter_type get(iter_type beg, iter_type end, bool intl, std::ios_base& str, std::ios_base::iostate& err, long double& units);
    /// Parses monetary value from an input iterator and writes the result to a long double or string.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get/get)
    iter_type get(iter_type beg, iter_type end, bool intl, std::ios_base& str, std::ios_base::iostate& err, string_type& digits);
    /// Class template std::money_get encapsulates the rules for parsing monetary values from character streams. The standard I/O manipulator std::get_money uses the std::money_get facet of the I/O stream's locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_get)
    extern auto id;
  };
  /// Class std::money_put encapsulates the rules for formatting monetary values as strings. The standard I/O manipulator std::put_money uses the std::money_put facet of the I/O stream's locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put)
  class money_put {
    /// Formats monetary value and writes the result to output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put/put)
    protected: virtual iter_type do_put(iter_type out, bool intl, std::ios_base& str, char_type fill, long double units);
    /// Formats monetary value and writes the result to output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put/put)
    virtual iter_type do_put(iter_type out, bool intl, std::ios_base& str, char_type fill, const string_type& digits);
    /// Class std::money_put encapsulates the rules for formatting monetary values as strings. The standard I/O manipulator std::put_money uses the std::money_put facet of the I/O stream's locale.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put)
    extern auto id;
    /// Formats monetary value and writes the result to output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put/put)
    public: iter_type put(iter_type out, bool intl, std::ios_base& f, char_type fill, long double quant);
    /// Formats monetary value and writes the result to output stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/money_put/put)
    iter_type put(iter_type out, bool intl, std::ios_base& f, char_type fill, const string_type& quant);
  };
  /// The facet std::moneypunct encapsulates monetary value format preferences. Stream I/O manipulators std::get_money and std::put_money use std::moneypunct through std::money_get and std::money_put for parsing monetary value input and formatting monetary value output.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct)
  class moneypunct {
    /// Public member function, calls the member function do_curr_symbol of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/curr_symbol)
    public: string_type curr_symbol();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/decimal_point)
    public: CharT decimal_point();
    /// Public member function, calls the member function do_curr_symbol of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/curr_symbol)
    protected: virtual string_type do_curr_symbol();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/decimal_point)
    protected: virtual CharT do_decimal_point();
    /// Public member function, calls the member function do_frac_digits of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/frac_digits)
    protected: virtual int do_frac_digits();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/grouping)
    protected: virtual std::string do_grouping();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    protected: virtual pattern do_neg_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    protected: virtual string_type do_negative_sign();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    protected: virtual pattern do_pos_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    protected: virtual string_type do_positive_sign();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/thousands_sep)
    protected: virtual char_type do_thousands_sep();
    /// Public member function, calls the member function do_frac_digits of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/frac_digits)
    public: int frac_digits();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/grouping)
    public: std::string grouping();
    /// The facet std::moneypunct encapsulates monetary value format preferences. Stream I/O manipulators std::get_money and std::put_money use std::moneypunct through std::money_get and std::money_put for parsing monetary value input and formatting monetary value output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct)
    extern auto id;
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    public: pattern neg_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    public: string_type negative_sign();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    public: pattern pos_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    public: string_type positive_sign();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/thousands_sep)
    public: char_type thousands_sep();
  };
  /// std::moneypunct_byname is a std::moneypunct facet which encapsulates monetary formatting preferences of a locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct_byname)
  class moneypunct_byname {
    /// Public member function, calls the member function do_curr_symbol of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/curr_symbol)
    public: string_type curr_symbol();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/decimal_point)
    public: CharT decimal_point();
    /// Public member function, calls the member function do_curr_symbol of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/curr_symbol)
    protected: virtual string_type do_curr_symbol();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/decimal_point)
    protected: virtual CharT do_decimal_point();
    /// Public member function, calls the member function do_frac_digits of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/frac_digits)
    protected: virtual int do_frac_digits();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/grouping)
    protected: virtual std::string do_grouping();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    protected: virtual pattern do_neg_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    protected: virtual string_type do_negative_sign();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    protected: virtual pattern do_pos_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    protected: virtual string_type do_positive_sign();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/thousands_sep)
    protected: virtual char_type do_thousands_sep();
    /// Public member function, calls the member function do_frac_digits of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/frac_digits)
    public: int frac_digits();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/grouping)
    public: std::string grouping();
    /// The facet std::moneypunct encapsulates monetary value format preferences. Stream I/O manipulators std::get_money and std::put_money use std::moneypunct through std::money_get and std::money_put for parsing monetary value input and formatting monetary value output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct)
    extern auto id;
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    public: pattern neg_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    public: string_type negative_sign();
    /// Public member function, calls the member function do_pos_format of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/pos_format)
    public: pattern pos_format();
    /// Public member function, calls the member function do_positive_sign of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/positive_sign)
    public: string_type positive_sign();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/moneypunct/thousands_sep)
    public: char_type thousands_sep();
  };
  /// Class std::num_get encapsulates the rules for parsing string representations of numeric values. 
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get)
  class num_get {
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    protected: virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, bool& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned short& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned int& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned long long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, float& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, double& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long double& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    virtual iter_type do_get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, void*& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    public: iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, bool& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned short& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned int& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, unsigned long long& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, float& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, double& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, long double& v);
    /// Public member function, calls the member function do_get of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get/get)
    iter_type get(iter_type in, iter_type end, std::ios_base& str, std::ios_base::iostate& err, void*& v);
    /// Class std::num_get encapsulates the rules for parsing string representations of numeric values. 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_get)
    extern auto id;
  };
  /// Class std::num_put encapsulates the rules for formatting numeric values as strings. 
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put)
  class num_put {
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    protected: virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, bool val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, long long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, unsigned long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, unsigned long long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, double val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, long double val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, const void* val);
    /// Class std::num_put encapsulates the rules for formatting numeric values as strings. 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put)
    extern auto id;
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    public: iter_type put(iter_type out, std::ios_base& str, char_type fill, bool val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, long long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, unsigned long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, unsigned long long val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, double val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, long double val);
    /// Public member function, calls the protected virtual member function do_put of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/num_put/put)
    iter_type put(iter_type out, std::ios_base& str, char_type fill, const void* val);
  };
  /// The facet std::numpunct encapsulates numeric punctuation preferences. Stream I/O operations use std::numpunct through std::num_get and std::num_put for parsing numeric input and formatting numeric output.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct)
  class numpunct {
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/decimal_point)
    public: char_type decimal_point();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/decimal_point)
    protected: virtual char_type do_decimal_point();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    protected: virtual string_type do_falsename();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/grouping)
    protected: virtual std::string do_grouping();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/thousands_sep)
    protected: virtual char_type do_thousands_sep();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    protected: virtual string_type do_truename();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    public: string_type falsename();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/grouping)
    public: std::string grouping();
    /// The facet std::numpunct encapsulates numeric punctuation preferences. Stream I/O operations use std::numpunct through std::num_get and std::num_put for parsing numeric input and formatting numeric output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct)
    extern auto id;
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/thousands_sep)
    public: char_type thousands_sep();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    public: string_type truename();
  };
  /// std::numpunct_byname is a std::numpunct facet which encapsulates numeric punctuation preferences of a locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct_byname)
  class numpunct_byname {
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/decimal_point)
    public: char_type decimal_point();
    /// Public member function, calls the member function do_decimal_point of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/decimal_point)
    protected: virtual char_type do_decimal_point();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    protected: virtual string_type do_falsename();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/grouping)
    protected: virtual std::string do_grouping();
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/thousands_sep)
    protected: virtual char_type do_thousands_sep();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    protected: virtual string_type do_truename();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    public: string_type falsename();
    /// Public member function, calls the member function do_grouping of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/grouping)
    public: std::string grouping();
    /// The facet std::numpunct encapsulates numeric punctuation preferences. Stream I/O operations use std::numpunct through std::num_get and std::num_put for parsing numeric input and formatting numeric output.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct)
    extern auto id;
    /// Public member function, calls the member function do_thousands_sep of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/thousands_sep)
    public: char_type thousands_sep();
    /// 1,2) Public member function, calls the member function do_truename and do_falsename of the most derived class respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/numpunct/truefalsename)
    public: string_type truename();
  };
  /// The class std::time_base provides the date order constants which are inherited by the std::time_get facets.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_base)
  class time_base {
  };
  /// Class template std::time_get encapsulates date and time parsing rules. The I/O manipulator std::get_time uses the std::time_get facet of the I/O stream's locale to convert text input to a std::tm object.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get)
  class time_get {
    /// Public member function, calls the protected virtual member function do_date_order of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/date_order)
    public: dateorder date_order();
    /// Public member function, calls the protected virtual member function do_date_order of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/date_order)
    protected: virtual dateorder do_date_order();
    /// Parses the date and time from the input character sequence [beg, end) according to the format provided in the character sequence [fmtbeg, fmtend). 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get)
    protected: virtual iter_type do_get(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm *t, char format, char modifier);
    /// Public member function, calls the protected virtual member function do_get_date of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_date)
    protected: virtual iter_type do_get_date(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_monthname of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_monthname)
    protected: virtual iter_type do_get_monthname(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_time of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_time)
    protected: virtual iter_type do_get_time(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_weekday of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_weekday)
    protected: virtual iter_type do_get_weekday(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_year of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_year)
    protected: virtual iter_type do_get_year(iter_type s, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Parses the date and time from the input character sequence [beg, end) according to the format provided in the character sequence [fmtbeg, fmtend). 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get)
    public: iter_type get(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t, const char_type* fmtbeg, const char_type* fmtend);
    /// Public member function, calls the protected virtual member function do_get_date of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_date)
    public: iter_type get_date(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_monthname of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_monthname)
    public: iter_type get_monthname(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_time of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_time)
    public: iter_type get_time(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_weekday of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_weekday)
    public: iter_type get_weekday(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_year of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_year)
    public: iter_type get_year(iter_type s, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Class template std::time_get encapsulates date and time parsing rules. The I/O manipulator std::get_time uses the std::time_get facet of the I/O stream's locale to convert text input to a std::tm object.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get)
    extern auto id;
  };
  /// std::time_get_byname is a std::time_get facet which encapsulates time and date parsing rules of the locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get_byname)
  class time_get_byname {
    /// Public member function, calls the protected virtual member function do_date_order of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/date_order)
    public: dateorder date_order();
    /// Public member function, calls the protected virtual member function do_date_order of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/date_order)
    protected: virtual dateorder do_date_order();
    /// Parses the date and time from the input character sequence [beg, end) according to the format provided in the character sequence [fmtbeg, fmtend). 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get)
    protected: virtual iter_type do_get(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm *t, char format, char modifier);
    /// Public member function, calls the protected virtual member function do_get_date of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_date)
    protected: virtual iter_type do_get_date(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_monthname of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_monthname)
    protected: virtual iter_type do_get_monthname(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_time of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_time)
    protected: virtual iter_type do_get_time(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_weekday of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_weekday)
    protected: virtual iter_type do_get_weekday(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_year of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_year)
    protected: virtual iter_type do_get_year(iter_type s, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Parses the date and time from the input character sequence [beg, end) according to the format provided in the character sequence [fmtbeg, fmtend). 
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get)
    public: iter_type get(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t, const char_type* fmtbeg, const char_type* fmtend);
    /// Public member function, calls the protected virtual member function do_get_date of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_date)
    public: iter_type get_date(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_monthname of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_monthname)
    public: iter_type get_monthname(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_time of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_time)
    public: iter_type get_time(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_weekday of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_weekday)
    public: iter_type get_weekday(iter_type beg, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Public member function, calls the protected virtual member function do_get_year of the most derived class.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get/get_year)
    public: iter_type get_year(iter_type s, iter_type end, std::ios_base& str, std::ios_base::iostate& err, std::tm* t);
    /// Class template std::time_get encapsulates date and time parsing rules. The I/O manipulator std::get_time uses the std::time_get facet of the I/O stream's locale to convert text input to a std::tm object.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_get)
    extern auto id;
  };
  /// Class template std::time_put encapsulates date and time formatting rules. The I/O manipulator std::put_time uses the std::time_put facet of the I/O stream's locale to generate text representation of an std::tm object.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put)
  class time_put {
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    protected: virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, char format, char modifier);
    /// Class template std::time_put encapsulates date and time formatting rules. The I/O manipulator std::put_time uses the std::time_put facet of the I/O stream's locale to generate text representation of an std::tm object.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put)
    extern auto id;
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    public: iter_type put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, const CharT* fmtbeg, const CharT* fmtend);
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    public: iter_type put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, char format, char modifier = 0);
  };
  /// std::time_put_byname is a std::time_put facet which encapsulates time and date formatting rules of the locale specified at its construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put_byname)
  class time_put_byname {
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    protected: virtual iter_type do_put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, char format, char modifier);
    /// Class template std::time_put encapsulates date and time formatting rules. The I/O manipulator std::put_time uses the std::time_put facet of the I/O stream's locale to generate text representation of an std::tm object.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put)
    extern auto id;
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    public: iter_type put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, const CharT* fmtbeg, const CharT* fmtend);
    /// Converts the calendar date and time stored in the std::tm object pointed to by t into a character string, according to the format string [fmtbeg, fmtend). The format string is the same as used by std::strftime, but each format specifier is processed by an individual call to do_put(), which can be customized by extending this facet.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/time_put/put)
    public: iter_type put(iter_type out, std::ios_base& str, char_type fill, const std::tm* t, char format, char modifier = 0);
  };
  /// Obtains a reference to a facet implemented by loc.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/use_facet)
  const Facet& use_facet(const std::locale& loc);
  /// std::wbuffer_convert is a wrapper over stream buffer of type std::basic_streambuf<char> which gives it the appearance of std::basic_streambuf<Elem>. 
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/wbuffer_convert)
  class wbuffer_convert {
    /// Returns the pointer to the underlying byte stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wbuffer_convert/rdbuf)
    std::streambuf* rdbuf();
    /// Returns the pointer to the underlying byte stream.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wbuffer_convert/rdbuf)
    std::streambuf* rdbuf(std::streambuf* bytebuf);
    /// Returns the current value of the conversion state, which is stored in this wbuffer_convert object. The conversion state may be explicitly set in the constructor and is updated by all conversion operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wbuffer_convert/state)
    state_type state();
  };
  /// Class template std::wstring_convert performs conversions between byte string std::string and wide string std::basic_string<Elem>, using an individual code conversion facet Codecvt. std::wstring_convert assumes ownership of the conversion facet, and cannot use a facet managed by a locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert)
  class wstring_convert {
    /// Returns the number of source characters that were successfully processed by the most recent from_bytes() or to_bytes().
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/converted)
    std::size_t converted();
    /// Converts a byte sequence to a wide string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/from_bytes)
    wide_string from_bytes(char byte);
    /// Converts a byte sequence to a wide string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/from_bytes)
    wide_string from_bytes(const char* ptr);
    /// Converts a byte sequence to a wide string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/from_bytes)
    wide_string from_bytes(const byte_string& str);
    /// Converts a byte sequence to a wide string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/from_bytes)
    wide_string from_bytes(const char* first, const char* last);
    /// Returns the current value of the conversion state, which is stored in this wstring_convert object. The conversion state may be explicitly set in the constructor and is updated by all conversion operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/state)
    state_type state();
    /// Converts a wide sequence to a byte string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/to_bytes)
    byte_string to_bytes(Elem wchar);
    /// Converts a wide sequence to a byte string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/to_bytes)
    byte_string to_bytes(const Elem* wptr);
    /// Converts a wide sequence to a byte string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/to_bytes)
    byte_string to_bytes(const wide_string& wstr);
    /// Converts a wide sequence to a byte string using the facet pointed to by cvtptr ﻿.
    /// [cppreference](https://en.cppreference.com/w/cpp/locale/wstring_convert/to_bytes)
    byte_string to_bytes(const Elem* first, const Elem* last);
  };
}
