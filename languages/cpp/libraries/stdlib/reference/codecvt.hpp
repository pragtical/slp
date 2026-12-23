/// Qualify names in `std` after including `<codecvt>`.
namespace std {
  /// The facets std::codecvt_utf8, std::codecvt_utf16, and std::codecvt_utf8_utf16 accept an optional value of type std::codecvt_mode as a template argument, which specifies optional features of the unicode string conversion.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_mode)
  class codecvt_mode;
  /// std::codecvt_utf16 is a std::codecvt facet which encapsulates conversion between a UTF-16 encoded byte string and UCS-2 or UTF-32 character string (depending on the type of Elem). This std::codecvt facet can be used to read and write UTF-16 files in binary mode.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_utf16)
  class codecvt_utf16 {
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
  /// std::codecvt_utf8 is a std::codecvt facet which encapsulates conversion between a UTF-8 encoded byte string and UCS-2 or UTF-32 character string (depending on the type of Elem). This std::codecvt facet can be used to read and write UTF-8 files, both text and binary.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_utf8)
  class codecvt_utf8 {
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
  /// std::codecvt_utf8_utf16 is a std::codecvt facet which encapsulates conversion between a UTF-8 encoded byte string and UTF-16 encoded character string. If Elem is a 32-bit type, one UTF-16 code unit will be stored in each 32-bit character of the output sequence.
  /// [cppreference](https://en.cppreference.com/w/cpp/locale/codecvt_utf8_utf16)
  class codecvt_utf8_utf16 {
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
}
