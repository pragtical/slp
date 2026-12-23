/// Include `<cwchar>` to use `WEOF`.
#define WEOF
/// Qualify names in `std` after including `<cwchar>`.
namespace std {
  /// Widens a single-byte character c to its wide character equivalent.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/btowc)
  std::wint_t btowc(int c);
  /// Reads the next wide character from the given input stream. getwc() may be implemented as a macro and may evaluate stream more than once.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetwc)
  std::wint_t fgetwc(std::FILE* stream);
  /// Reads at most count - 1 wide characters from the given file stream and stores them in str. The produced wide string is always null-terminated. Parsing stops if end-of-file occurs or a newline wide character is found, in which case str will contain that wide newline character.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetws)
  wchar_t* fgetws(wchar_t* str, int count, std::FILE* stream);
  /// Writes a wide character ch to the given output stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputwc)
  std::wint_t fputwc(wchar_t ch, std::FILE* stream);
  /// Writes every wide character from the null-terminated wide string str to the output stream stream, as if by repeatedly executing std::fputwc.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputws)
  int fputws(const wchar_t* str, std::FILE* stream);
  /// If mode > 0, attempts to make stream wide-oriented. If mode < 0, attempts to make stream byte-oriented. If mode == 0, only queries the current orientation of the stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwide)
  int fwide(std::FILE* stream, int mode);
  /// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwprintf)
  int fwprintf(std::FILE* stream, const wchar_t* format, ...);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwscanf)
  int fwscanf(std::FILE* stream, const wchar_t* format, ...);
  /// Reads the next wide character from the given input stream. getwc() may be implemented as a macro and may evaluate stream more than once.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fgetwc)
  std::wint_t getwc(std::FILE* stream);
  /// Reads the next wide character from stdin.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/getwchar)
  std::wint_t getwchar();
  /// Determines the size, in bytes, of the remainder of the multibyte character whose first byte is pointed to by s, given the current conversion state ps.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbrlen)
  std::size_t mbrlen(const char* s, std::size_t n, std::mbstate_t* ps);
  /// Converts a narrow multibyte character to a wide character.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbrtowc)
  std::size_t mbrtowc(wchar_t* pwc, const char* s, std::size_t n, std::mbstate_t* ps);
  /// If ps is not a null pointer, the mbsinit function determines whether the pointed-to std::mbstate_t object describes the initial conversion state.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbsinit)
  int mbsinit(const std::mbstate_t* ps);
  /// Converts a null-terminated multibyte character sequence, which begins in the conversion state described by *ps, from the array whose first element is pointed to by *src to its wide character representation. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbsrtowcs)
  std::size_t mbsrtowcs(wchar_t* dst, const char** src, std::size_t len, std::mbstate_t* ps);
  /// Writes a wide character ch to the given output stream stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fputwc)
  std::wint_t putwc(wchar_t ch, std::FILE* stream);
  /// Writes a wide character ch to stdout.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/putwchar)
  std::wint_t putwchar(wchar_t ch);
  /// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwprintf)
  int swprintf(wchar_t* buffer, std::size_t size, const wchar_t* format, ...);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwscanf)
  int swscanf(const wchar_t* buffer, const wchar_t* format, ...);
  /// If ch does not equal WEOF, pushes the wide character ch into the input buffer associated with the stream stream in such a manner than subsequent read operation from stream will retrieve that wide character. The external device associated with the stream is not modified.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/ungetwc)
  std::wint_t ungetwc(std::wint_t ch, std::FILE* stream);
  /// Loads the data from locations, defined by vlist,, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwprintf)
  int vfwprintf(std::FILE* stream, const wchar_t* format, va_list vlist);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwscanf)
  int vfwscanf(std::FILE* stream, const wchar_t* format, std::va_list vlist);
  /// Loads the data from locations, defined by vlist,, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwprintf)
  int vswprintf(wchar_t* buffer, std::size_t buf_size, const wchar_t* format, va_list vlist);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwscanf)
  int vswscanf(const wchar_t* buffer, const wchar_t* format, std::va_list vlist);
  /// Loads the data from locations, defined by vlist,, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwprintf)
  int vwprintf(const wchar_t* format, va_list vlist);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/vfwscanf)
  int vwscanf(const wchar_t* format, std::va_list vlist);
  /// Converts a wide character to its narrow multibyte representation.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/wcrtomb)
  std::size_t wcrtomb(char* s, wchar_t wc, std::mbstate_t* ps);
  /// Appends a copy of the wide string pointed to by src to the end of the wide string pointed to by dest. The wide character src replaces the null terminator at the end of dest. The resulting wide string is null-terminated.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcscat)
  wchar_t* wcscat(wchar_t* dest, const wchar_t* src);
  /// Finds the first occurrence of the wide character ch in the wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcschr)
  const wchar_t* wcschr(const wchar_t* str, wchar_t ch);
  /// Finds the first occurrence of the wide character ch in the wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcschr)
  wchar_t* wcschr(wchar_t* str, wchar_t ch);
  /// Compares two null-terminated wide strings lexicographically.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcscmp)
  int wcscmp(const wchar_t* lhs, const wchar_t* rhs);
  /// Compares two null-terminated wide strings according to the locale most recently installed by std::setlocale, as defined by the LC_COLLATE category.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcscoll)
  int wcscoll(const wchar_t* lhs, const wchar_t* rhs);
  /// Copies the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcscpy)
  wchar_t* wcscpy(wchar_t* dest, const wchar_t* src);
  /// Returns the length of the maximum initial segment of the wide string pointed to by dest, that consists of only the characters not found in wide string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcscspn)
  std::size_t wcscspn(const wchar_t* dest, const wchar_t* src);
  /// Converts the date and time information from a given calendar time time to a null-terminated wide character string str according to format string format. Up to count wide characters are written.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/wcsftime)
  std::size_t wcsftime(wchar_t* str, std::size_t count, const wchar_t* format, const std::tm* time);
  /// Returns the length of a wide string, that is the number of non-null wide characters that precede the terminating null wide character.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcslen)
  std::size_t wcslen(const wchar_t* str);
  /// Appends at most count wide characters from the wide string pointed to by src to the end of the character string pointed to by dest, stopping if the null terminator is copied. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsncat)
  wchar_t* wcsncat(wchar_t* dest, const wchar_t* src, std::size_t count);
  /// Compares at most count wide characters of two null-terminated wide strings. The comparison is done lexicographically.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsncmp)
  int wcsncmp(const wchar_t* lhs, const wchar_t* rhs, std::size_t count);
  /// Copies at most count characters of the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsncpy)
  wchar_t* wcsncpy(wchar_t* dest, const wchar_t* src, std::size_t count);
  /// Finds the first character in wide string pointed to by dest, that is also in wide string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcspbrk)
  const wchar_t* wcspbrk(const wchar_t* dest, const wchar_t* src);
  /// Finds the first character in wide string pointed to by dest, that is also in wide string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcspbrk)
  wchar_t* wcspbrk(wchar_t* dest, const wchar_t* src);
  /// Finds the last occurrence of the wide character ch in the wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsrchr)
  const wchar_t* wcsrchr(const wchar_t* str, wchar_t ch);
  /// Finds the last occurrence of the wide character ch in the wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsrchr)
  wchar_t* wcsrchr(wchar_t* str, wchar_t ch);
  /// Converts a sequence of wide characters from the array whose first element is pointed to by *src to its narrow multibyte representation that begins in the conversion state described by *ps. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/wcsrtombs)
  std::size_t wcsrtombs(char* dst, const wchar_t** src, std::size_t len, std::mbstate_t* ps);
  /// Returns the length of the maximum initial segment of the wide string pointed to by dest, that consists of only the characters found in wide string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsspn)
  size_t wcsspn(const wchar_t* dest, const wchar_t* src);
  /// Finds the first occurrence of the wide string src in the wide string pointed to by dest. The terminating null characters are not compared.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsstr)
  const wchar_t* wcsstr(const wchar_t* dest, const wchar_t* src);
  /// Finds the first occurrence of the wide string src in the wide string pointed to by dest. The terminating null characters are not compared.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsstr)
  wchar_t* wcsstr(wchar_t* dest, const wchar_t* src);
  /// Interprets a floating point value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstof)
  double wcstod(const wchar_t* str, wchar_t** str_end);
  /// Interprets a floating point value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstof)
  float wcstof(const wchar_t* str, wchar_t** str_end);
  /// Finds the next token in a null-terminated wide string pointed to by str. The separator characters are identified by null-terminated wide string pointed to by delim.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstok)
  wchar_t* wcstok(wchar_t* str, const wchar_t* delim, wchar_t ** ptr);
  /// Interprets an integer value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstol)
  long wcstol(const wchar_t* str, wchar_t** str_end, int base);
  /// Interprets a floating point value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstof)
  long double wcstold(const wchar_t* str, wchar_t** str_end);
  /// Interprets an integer value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstol)
  long long wcstoll(const wchar_t* str, wchar_t** str_end, int base);
  /// Interprets an unsigned integer value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstoul)
  unsigned long wcstoul(const wchar_t* str, wchar_t** str_end, int base);
  /// Interprets an unsigned integer value in a wide string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcstoul)
  unsigned long long wcstoull(const wchar_t* str, wchar_t** str_end, int base);
  /// Transforms the null-terminated wide string pointed to by src into the implementation-defined form such that comparing two transformed strings with std::wcscmp gives the same result as comparing the original strings with std::wcscoll, in the current C locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wcsxfrm)
  std::size_t wcsxfrm(wchar_t* dest, const wchar_t* src, std::size_t count);
  /// Narrows a wide character c if its multibyte character equivalent in the initial shift state is a single byte.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/wctob)
  int wctob(std::wint_t c);
  /// Locates the first occurrence of wide character ch in the initial count wide characters of the wide character array pointed to by ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemchr)
  const wchar_t* wmemchr(const wchar_t* ptr, wchar_t ch, std::size_t count);
  /// Locates the first occurrence of wide character ch in the initial count wide characters of the wide character array pointed to by ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemchr)
  wchar_t* wmemchr(wchar_t* ptr, wchar_t ch, std::size_t count);
  /// Compares the first count wide characters of the wide character arrays pointed to by lhs and rhs. The comparison is done lexicographically.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemcmp)
  int wmemcmp(const wchar_t* lhs, const wchar_t* rhs, std::size_t count);
  /// Copies exactly count successive wide characters from the wide character array pointed to by src to the wide character array pointed to by dest. If the objects overlap, the behavior is undefined. If count is zero, the function does nothing.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemcpy)
  wchar_t* wmemcpy(wchar_t* dest, const wchar_t* src, std::size_t count);
  /// Copies exactly count successive wide characters from the wide character array pointed to by src to the wide character array pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemmove)
  wchar_t* wmemmove(wchar_t* dest, const wchar_t* src, std::size_t count);
  /// Copies the wide character ch into each of the first count wide characters of the wide character array pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/wide/wmemset)
  wchar_t* wmemset(wchar_t* dest, wchar_t ch, std::size_t count);
  /// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwprintf)
  int wprintf(const wchar_t* format, ...);
  /// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/c/fwscanf)
  int wscanf(const wchar_t* format, ...);
}
