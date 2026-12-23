/// Compare a wide-character input result with `WEOF` before narrowing it to `wchar_t`. Use `ferror` to distinguish a read error from end of file.
#define WEOF

/// Widens a single-byte character c (reinterpreted as unsigned char) to its wide character equivalent.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/btowc)
wint_t btowc(int c);

/// Reads the next wide character from the given input stream. getwc() may be implemented as a macro and may evaluate stream more than once.
/// [cppreference](https://en.cppreference.com/w/c/io/fgetwc)
wint_t fgetwc(FILE *stream);

/// Reads at most count - 1 wide characters from the given file stream and stores them in str. The produced wide string is always null-terminated. Parsing stops if end-of-file occurs or a newline wide character is found, in which case str will contain that wide newline character.
/// [cppreference](https://en.cppreference.com/w/c/io/fgetws)
wchar_t* fgetws(wchar_t* str, int count, FILE* stream);

/// Reads at most count - 1 wide characters from the given file stream and stores them in str. The produced wide string is always null-terminated. Parsing stops if end-of-file occurs or a newline wide character is found, in which case str will contain that wide newline character.
/// [cppreference](https://en.cppreference.com/w/c/io/fgetws)
wchar_t* fgetws(wchar_t* restrict str, int count, FILE* restrict stream);

/// Writes a wide character ch to the given output stream stream.
/// [cppreference](https://en.cppreference.com/w/c/io/fputwc)
wint_t fputwc(wchar_t ch, FILE* stream);

/// Writes every character from the null-terminated wide string str to the output stream stream, as if by repeatedly executing fputwc.
/// [cppreference](https://en.cppreference.com/w/c/io/fputws)
int fputws(const wchar_t *str, FILE *stream);

/// Writes every character from the null-terminated wide string str to the output stream stream, as if by repeatedly executing fputwc.
/// [cppreference](https://en.cppreference.com/w/c/io/fputws)
int fputws(const wchar_t * restrict str, FILE * restrict stream);

/// If mode > 0, attempts to make stream wide-oriented. If mode < 0, attempts to make stream byte-oriented. If mode == 0, only queries the current orientation of the stream.
/// [cppreference](https://en.cppreference.com/w/c/io/fwide)
int fwide(FILE* stream, int mode);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int fwprintf(FILE* stream, const wchar_t* format, ...);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int fwprintf(FILE* restrict stream, const wchar_t* restrict format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int fwscanf(FILE *stream, const wchar_t *format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int fwscanf(FILE *restrict stream, const wchar_t *restrict format, ...);

/// Reads the next wide character from the given input stream. getwc() may be implemented as a macro and may evaluate stream more than once.
/// [cppreference](https://en.cppreference.com/w/c/io/fgetwc)
wint_t getwc(FILE *stream);

/// Reads the next wide character from stdin.
/// [cppreference](https://en.cppreference.com/w/c/io/getwchar)
wint_t getwchar(void);

/// Determines the size, in bytes, of the representation of a multibyte character.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrlen)
size_t mbrlen(const char* s, size_t n, mbstate_t* ps);

/// Determines the size, in bytes, of the representation of a multibyte character.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrlen)
size_t mbrlen(const char* restrict s, size_t n, mbstate_t* restrict ps);

/// Converts a narrow multibyte character to its wide character representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrtowc)
size_t mbrtowc(wchar_t* pwc, const char* s, size_t n, mbstate_t* ps);

/// Converts a narrow multibyte character to its wide character representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbrtowc)
size_t mbrtowc(wchar_t *restrict pwc, const char *restrict s, size_t n, mbstate_t *restrict ps);

/// If ps is not a null pointer, the mbsinit function determines whether the pointed-to mbstate_t object describes the initial conversion state.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbsinit)
int mbsinit(const mbstate_t* ps);

/// Converts a null-terminated multibyte character sequence, which begins in the conversion state described by *ps, from the array whose first element is pointed to by *src to its wide character representation. 
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbsrtowcs)
size_t mbsrtowcs(wchar_t* dst, const char** src, size_t len, mbstate_t* ps);

/// Converts a null-terminated multibyte character sequence, which begins in the conversion state described by *ps, from the array whose first element is pointed to by *src to its wide character representation. 
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/mbsrtowcs)
size_t mbsrtowcs(wchar_t *restrict dst, const char **restrict src, size_t len, mbstate_t *restrict ps);

/// Writes a wide character ch to the given output stream stream.
/// [cppreference](https://en.cppreference.com/w/c/io/fputwc)
wint_t putwc(wchar_t ch, FILE* stream);

/// Writes a wide character ch to stdout.
/// [cppreference](https://en.cppreference.com/w/c/io/putwchar)
wint_t putwchar(wchar_t ch);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int swprintf(wchar_t* buffer, size_t bufsz, const wchar_t* format, ...);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int swprintf(wchar_t* restrict buffer, size_t bufsz, const wchar_t* restrict format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int swscanf(const wchar_t *buffer, const wchar_t *format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int swscanf(const wchar_t *restrict buffer, const wchar_t *restrict format, ...);

/// If ch does not equal WEOF, pushes the wide character ch into the input buffer associated with the stream stream in such a manner that subsequent read operation from stream will retrieve that wide character. The external device associated with the stream is not modified.
/// [cppreference](https://en.cppreference.com/w/c/io/ungetwc)
wint_t ungetwc(wint_t ch, FILE *stream);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vfwprintf(FILE* stream, const wchar_t* format, va_list vlist);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vfwprintf(FILE* restrict stream, const wchar_t* restrict format, va_list vlist);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwscanf)
int vfwscanf(FILE *restrict stream, const wchar_t *restrict format, va_list vlist);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vswprintf(wchar_t* buffer, size_t bufsz, const wchar_t* format, va_list vlist);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vswprintf(wchar_t* restrict buffer, size_t bufsz, const wchar_t* restrict format, va_list vlist);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwscanf)
int vswscanf(const wchar_t *restrict buffer, const wchar_t *restrict format, va_list vlist);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vwprintf(const wchar_t* format, va_list vlist);

/// Loads the data from locations, defined by vlist, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwprintf)
int vwprintf(const wchar_t* restrict format, va_list vlist);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into locations defined by vlist.
/// [cppreference](https://en.cppreference.com/w/c/io/vfwscanf)
int vwscanf(const wchar_t *restrict format, va_list vlist);

/// Converts a wide character to its narrow multibyte representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/wcrtomb)
size_t wcrtomb(char *s, wchar_t wc, mbstate_t *ps);

/// Converts a wide character to its narrow multibyte representation.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/wcrtomb)
size_t wcrtomb(char *restrict s, wchar_t wc, mbstate_t *restrict ps);

/// Appends a copy of the wide string pointed to by src to the end of the wide string pointed to by dest. 
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscat)
wchar_t * wcscat(wchar_t *dest, const wchar_t *src);

/// Appends a copy of the wide string pointed to by src to the end of the wide string pointed to by dest. 
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscat)
wchar_t * wcscat(wchar_t *restrict dest, const wchar_t *restrict src);

/// Finds the first occurrence of the wide character ch in the wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcschr)
wchar_t * wcschr(const wchar_t *str, wchar_t ch);

/// Finds the first occurrence of the wide character ch in the wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcschr)
/*QWchar_t*/ * wcschr(/*QWchar_t*/ *str, wchar_t ch);

/// Compares two null-terminated wide strings lexicographically.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscmp)
int wcscmp(const wchar_t* lhs, const wchar_t* rhs);

/// Compares two null-terminated wide strings according to the collation order defined by the LC_COLLATE category of the currently installed locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscoll)
int wcscoll(const wchar_t *lhs, const wchar_t *rhs);

/// Copies the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest. The behavior is undefined if the dest array is not large enough. The behavior is undefined if the strings overlap.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscpy)
wchar_t* wcscpy(wchar_t* dest, const wchar_t* src);

/// Copies the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest. The behavior is undefined if the dest array is not large enough. The behavior is undefined if the strings overlap.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscpy)
wchar_t* wcscpy(wchar_t* restrict dest, const wchar_t* restrict src);

/// Returns the length of the maximum initial segment of the wide string pointed to by dest, that consists of only the characters not found in wide string pointed to by src.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcscspn)
size_t wcscspn(const wchar_t* dest, const wchar_t* src);

/// Converts the date and time information from a given calendar time time to a null-terminated wide character string str according to format string format. Up to count bytes are written.
/// [cppreference](https://en.cppreference.com/w/c/chrono/wcsftime)
size_t wcsftime(wchar_t* str, size_t count, const wchar_t* format, const struct tm* time);

/// Returns the length of a wide string, that is the number of non-null wide characters that precede the terminating null wide character.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcslen)
size_t wcslen(const wchar_t *str);

/// Appends at most count wide characters from the wide string pointed to by src, stopping if the null terminator is copied, to the end of the character string pointed to by dest. 
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsncat)
wchar_t * wcsncat(wchar_t *dest, const wchar_t *src, size_t count);

/// Appends at most count wide characters from the wide string pointed to by src, stopping if the null terminator is copied, to the end of the character string pointed to by dest. 
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsncat)
wchar_t * wcsncat(wchar_t *restrict dest, const wchar_t *restrict src, size_t count);

/// Compares at most count wide characters of two null-terminated wide strings. The comparison is done lexicographically.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsncmp)
int wcsncmp(const wchar_t* lhs, const wchar_t* rhs, size_t count);

/// Copies at most count characters of the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsncpy)
wchar_t* wcsncpy(wchar_t* dest, const wchar_t* src, size_t count);

/// Copies at most count characters of the wide string pointed to by src (including the terminating null wide character) to wide character array pointed to by dest.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsncpy)
wchar_t * wcsncpy(wchar_t *restrict dest, const wchar_t *restrict src, size_t count);

/// Finds the first character in wide string pointed to by dest, that is also in wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcspbrk)
wchar_t * wcspbrk(const wchar_t *dest, const wchar_t *str);

/// Finds the first character in wide string pointed to by dest, that is also in wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcspbrk)
/*QWchar_t*/ * wcspbrk(/*QWchar_t*/ *dest, const wchar_t *str);

/// Finds the last occurrence of the wide character ch in the wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsrchr)
wchar_t * wcsrchr(const wchar_t *str, wchar_t ch);

/// Finds the last occurrence of the wide character ch in the wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsrchr)
/*QWchar_t*/ * wcsrchr(/*QWchar_t*/ *str, wchar_t ch);

/// Converts a sequence of wide characters from the array whose first element is pointed to by *src to its narrow multibyte representation that begins in the conversion state described by *ps. 
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/wcsrtombs)
size_t wcsrtombs(char *dst, const wchar_t **src, size_t len, mbstate_t* ps);

/// Converts a sequence of wide characters from the array whose first element is pointed to by *src to its narrow multibyte representation that begins in the conversion state described by *ps. 
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/wcsrtombs)
size_t wcsrtombs(char *restrict dst, const wchar_t **restrict src, size_t len, mbstate_t *restrict ps);

/// Returns the length of the maximum initial segment of the wide string pointed to by dest, that consists of only the characters found in wide string pointed to by src.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsspn)
size_t wcsspn(const wchar_t* dest, const wchar_t* src);

/// Finds the first occurrence of the wide string src in the wide string pointed to by dest. The terminating null characters are not compared.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsstr)
wchar_t * wcsstr(const wchar_t *dest, const wchar_t *src);

/// Finds the first occurrence of the wide string src in the wide string pointed to by dest. The terminating null characters are not compared.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsstr)
/*QWchar_t*/ * wcsstr(/*QWchar_t*/ *dest, const wchar_t *src);

/// Interprets a floating-point value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstof)
double wcstod(const wchar_t* str, wchar_t** str_end);

/// Interprets a floating-point value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstof)
double wcstod(const wchar_t* restrict str, wchar_t** restrict str_end);

/// Interprets a floating-point value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstof)
float wcstof(const wchar_t* restrict str, wchar_t** restrict str_end);

/// Finds the next token in a null-terminated wide string pointed to by str. The separator characters are identified by null-terminated wide string pointed to by delim.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstok)
wchar_t* wcstok(wchar_t* str, const wchar_t* delim, wchar_t** ptr);

/// Finds the next token in a null-terminated wide string pointed to by str. The separator characters are identified by null-terminated wide string pointed to by delim.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstok)
wchar_t* wcstok(wchar_t* restrict str, const wchar_t* restrict delim, wchar_t** restrict ptr);

/// Interprets an integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstol)
long wcstol(const wchar_t * str, wchar_t ** str_end, int base);

/// Interprets an integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstol)
long wcstol(const wchar_t * restrict str, wchar_t ** restrict str_end, int base);

/// Interprets a floating-point value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstof)
long double wcstold(const wchar_t* restrict str, wchar_t** restrict str_end);

/// Interprets an integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstol)
long long wcstoll(const wchar_t * restrict str, wchar_t ** restrict str_end, int base);

/// Interprets an unsigned integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstoul)
unsigned long wcstoul(const wchar_t* str, wchar_t** str_end, int base);

/// Interprets an unsigned integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstoul)
unsigned long wcstoul(const wchar_t * restrict str, wchar_t ** restrict str_end, int base);

/// Interprets an unsigned integer value in a wide string pointed to by str.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcstoul)
unsigned long long wcstoull(const wchar_t * restrict str, wchar_t ** restrict str_end, int base);

/// Transforms the null-terminated wide string pointed to by src into the implementation-defined form such that comparing two transformed strings with wcscmp gives the same result as comparing the original strings with wcscoll, in the current C locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsxfrm)
size_t wcsxfrm(wchar_t* dest, const wchar_t* src, size_t count);

/// Transforms the null-terminated wide string pointed to by src into the implementation-defined form such that comparing two transformed strings with wcscmp gives the same result as comparing the original strings with wcscoll, in the current C locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wcsxfrm)
size_t wcsxfrm(wchar_t* restrict dest, const wchar_t* restrict src, size_t count);

/// Narrows a wide character c if its multibyte character equivalent in the initial shift state is a single byte.
/// [cppreference](https://en.cppreference.com/w/c/string/multibyte/wctob)
int wctob(wint_t c);

/// Locates the first occurrence of wide character ch in the initial count wide characters of the wide character array or integer array of compatible type, pointed to by ptr.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemchr)
wchar_t * wmemchr(const wchar_t *ptr, wchar_t ch, size_t count);

/// Locates the first occurrence of wide character ch in the initial count wide characters of the wide character array or integer array of compatible type, pointed to by ptr.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemchr)
/*QWchar_t*/ * wmemchr(/*Qwchar_t*/ *ptr, wchar_t ch, size_t count);

/// Compares the first count wide characters of the wide character (or compatible integer type) arrays pointed to by lhs and rhs. The comparison is done lexicographically.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemcmp)
int wmemcmp(const wchar_t* lhs, const wchar_t* rhs, size_t count);

/// Copies exactly count successive wide characters from the wide character array pointed to by src to the wide character array pointed to by dest. If the objects overlap, the behavior is undefined. If count is zero, the function does nothing.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemcpy)
wchar_t* wmemcpy(wchar_t* dest, const wchar_t* src, size_t count);

/// Copies exactly count successive wide characters from the wide character array pointed to by src to the wide character array pointed to by dest. If the objects overlap, the behavior is undefined. If count is zero, the function does nothing.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemcpy)
wchar_t * wmemcpy(wchar_t *restrict dest, const wchar_t *restrict src, size_t count);

/// Copies exactly count successive wide characters from the wide character array pointed to by src to the wide character array pointed to by dest. If count is zero, the function does nothing. The arrays may overlap: copying takes place as if the wide characters were copied to a temporary wide character array and then copied from the temporary array to dest.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemmove)
wchar_t* wmemmove(wchar_t* dest, const wchar_t* src, size_t count);

/// Copies the wide character ch into each of the first count wide characters of the wide character array (or integer array of compatible type) pointed to by dest.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wmemset)
wchar_t* wmemset(wchar_t* dest, wchar_t ch, size_t count);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int wprintf(const wchar_t* format, ...);

/// Loads the data from the given locations, converts them to wide string equivalents and writes the results to a variety of sinks.
/// [cppreference](https://en.cppreference.com/w/c/io/fwprintf)
int wprintf(const wchar_t* restrict format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int wscanf(const wchar_t *format, ...);

/// Reads data from the a variety of sources, interprets it according to format and stores the results into given locations.
/// [cppreference](https://en.cppreference.com/w/c/io/fwscanf)
int wscanf(const wchar_t *restrict format, ...);
