/// The EXIT_SUCCESS and EXIT_FAILURE macros expand into integral constant expressions that can be used as arguments to the std::exit function (and, therefore, as the values to return from the main function), and indicate program execution status.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/EXIT_status)
#define EXIT_FAILURE
/// The EXIT_SUCCESS and EXIT_FAILURE macros expand into integral constant expressions that can be used as arguments to the std::exit function (and, therefore, as the values to return from the main function), and indicate program execution status.
/// [cppreference](https://en.cppreference.com/w/cpp/utility/program/EXIT_status)
#define EXIT_SUCCESS
/// Include `<cstdlib>` to use `MB_CUR_MAX`.
#define MB_CUR_MAX
/// Expands to an integer constant expression equal to the maximum value returned by the function std::rand. This value is implementation dependent. It's guaranteed that this value is at least 32767.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/random/RAND_MAX)
#define RAND_MAX
/// Qualify names in `std` after including `<cstdlib>`.
namespace std {
  /// Causes normal program termination to occur without completely cleaning the resources.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/_Exit)
  void _Exit(int exit_code);
  /// Allocate size bytes of uninitialized storage whose alignment is specified by alignment (implicitly creating objects in the destination area). The size parameter must be an integral multiple of alignment.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/c/aligned_alloc)
  void* aligned_alloc(std::size_t alignment, std::size_t size);
  /// Registers the function pointed to by func to be called on quick program termination (via std::quick_exit).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/at_quick_exit)
  int at_quick_exit(/*atexit-handler*/* func);
  /// Registers the function pointed to by func to be called on normal program termination (via std::exit() or returning from the main function)
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/atexit)
  int atexit(/* c-atexit-handler */* func);
  /// Interprets a floating point value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/atof)
  double atof(const char* str);
  /// Interprets an integer value in a byte string pointed to by str. The implied radix is always 10.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/atoi)
  int atoi(const char* str);
  /// Interprets an integer value in a byte string pointed to by str. The implied radix is always 10.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/atoi)
  long atol(const char* str);
  /// Interprets an integer value in a byte string pointed to by str. The implied radix is always 10.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/atoi)
  long long atoll(const char* str);
  /// Finds an element equal to element pointed to by key in an array pointed to by ptr. 
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/bsearch)
  void* bsearch(const void* key, const void* ptr, std::size_t count, std::size_t size, /* c-compare-pred */* comp);
  /// Allocates memory for an array of num objects of size size, initializes it to all bits zero (implicitly creating objects in the destination area).
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/c/calloc)
  void* calloc(std::size_t num, std::size_t size);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  class div_t {
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto quot;
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto rem;
  };
  /// Causes normal program termination to occur.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/exit)
  void exit(int exit_code);
  /// Deallocates the space previously allocated by std::malloc, std::calloc, std::aligned_alloc(since C++17), or std::realloc.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/c/free)
  void free(void* ptr);
  /// Searches the environment list provided by the host environment (the OS), for a string that matches the C string pointed to by env_var and returns a pointer to the C string that is associated with the matched environment list member.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/getenv)
  char* getenv(const char* env_var);
  /// Computes the absolute value of the integer number num. The behavior is undefined if the result cannot be represented by the return type.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/abs)
  long labs(long num);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  std::ldiv_t ldiv(long x, long y);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  class ldiv_t {
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto quot;
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto rem;
  };
  /// Computes the absolute value of the integer number num. The behavior is undefined if the result cannot be represented by the return type.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/abs)
  long long llabs(long long num);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  std::lldiv_t lldiv(long long x, long long y);
  /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
  class lldiv_t {
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto quot;
    /// Computes both the quotient and the remainder of the division of the numerator x by the denominator y.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/math/div)
    extern auto rem;
  };
  /// Allocates size bytes of uninitialized storage.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/c/malloc)
  void* malloc(std::size_t size);
  /// Determines the size, in bytes, of the multibyte character whose first byte is pointed to by s.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mblen)
  int mblen(const char* s, std::size_t n);
  /// Converts a multibyte character string from the array whose first element is pointed to by src to its wide character representation. Converted characters are stored in the successive elements of the array pointed to by dst. No more than len wide characters are written to the destination array.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbstowcs)
  std::size_t mbstowcs(wchar_t* dst, const char* src, std::size_t len);
  /// Converts a multibyte character whose first byte is pointed to by s to a wide character, written to *pwc if pwc is not null.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/mbtowc)
  int mbtowc(wchar_t* pwc, const char* s, std::size_t n);
  /// Sorts the given array pointed to by ptr in ascending order. The array contains count elements of size bytes. Function pointed to by comp is used for object comparison.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/qsort)
  void qsort(void *ptr, std::size_t count, std::size_t size, /* c-compare-pred */* comp);
  /// Causes normal program termination to occur without completely cleaning the resources.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/quick_exit)
  void quick_exit(int exit_code);
  /// Returns a pseudo-random integral value from the range [​0​, RAND_MAX].
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/random/rand)
  int rand();
  /// Reallocates the given area of memory (implicitly creating objects in the destination area). It must be previously allocated by std::malloc, std::calloc or std::realloc and not yet freed with std::free, otherwise, the results are undefined.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/c/realloc)
  void* realloc(void* ptr, std::size_t new_size);
  /// Seeds the pseudo-random number generator used by std::rand() with the value seed.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/random/srand)
  void srand(unsigned seed);
  /// Interprets a floating point value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtof)
  double strtod(const char* str, char** str_end);
  /// Interprets a floating point value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtof)
  float strtof(const char* str, char** str_end);
  /// Interprets an integer value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtol)
  long strtol(const char* str, char** str_end, int base);
  /// Interprets a floating point value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtof)
  long double strtold(const char* str, char** str_end);
  /// Interprets an integer value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtol)
  long long strtoll(const char* str, char** str_end, int base);
  /// Interprets an unsigned integer value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtoul)
  unsigned long strtoul(const char* str, char** str_end, int base);
  /// Interprets an unsigned integer value in a byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtoul)
  unsigned long long strtoull(const char* str, char** str_end, int base);
  /// Calls the host environment's command processor (e.g. /bin/sh, cmd.exe) with the parameter command. Returns an implementation-defined value (usually the value that the invoked program returns).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/program/system)
  int system(const char* command);
  /// Converts a sequence of wide characters from the array whose first element is pointed to by src to its narrow multibyte representation that begins in the initial shift state. Converted characters are stored in the successive elements of the char array pointed to by dst. No more than len bytes are written to the destination array.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/wcstombs)
  std::size_t wcstombs(char* dst, const wchar_t* src, std::size_t len);
  /// Converts a wide character wc to multibyte encoding and stores it (including any shift sequences) in the char array whose first element is pointed to by s. No more than MB_CUR_MAX characters are stored. The conversion is affected by the current locale's LC_CTYPE category.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/multibyte/wctomb)
  int wctomb(char* s, wchar_t wc);
}
