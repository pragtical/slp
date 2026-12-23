/// Convert the initial numeric part of a string. Use a `strto*` conversion instead when
/// invalid input must be detected.
double atof(const char *text);
/// Convert the initial numeric part of a string. Use a `strto*` conversion instead when
/// invalid input must be detected.
int atoi(const char *text);
/// Convert the initial numeric part of a string. Use a `strto*` conversion instead when
/// invalid input must be detected.
long atol(const char *text);
/// Convert the initial numeric part of a string. Use a `strto*` conversion instead when
/// invalid input must be detected.
long long atoll(const char *text);
/// Parse a floating-point prefix. The end pointer identifies the first unconsumed
/// character.
double strtod(const char *text, char **end);
/// Parse a floating-point prefix. The end pointer identifies the first unconsumed
/// character.
float strtof(const char *text, char **end);
/// Parse a floating-point prefix. The end pointer identifies the first unconsumed
/// character.
long double strtold(const char *text, char **end);
/// Parse an integer in the supplied base. Check `endptr` for unconsumed input and `errno`
/// for range errors.
long strtol(const char *text, char **end, int base);
/// Parse an integer in the supplied base. Check `endptr` for unconsumed input and `errno`
/// for range errors.
long long strtoll(const char *text, char **end, int base);
/// Parse an integer in the supplied base. Check `endptr` for unconsumed input and `errno`
/// for range errors.
unsigned long strtoul(const char *text, char **end, int base);
/// Parse an integer in the supplied base. Check `endptr` for unconsumed input and `errno`
/// for range errors.
unsigned long long strtoull(const char *text, char **end, int base);
/// Return a pseudorandom integer between zero and `RAND_MAX`. The sequence is unsuitable
/// for secrets.
int rand(void);
/// Seed `rand` once. Reusing a seed repeats the sequence on the same implementation.
void srand(unsigned int seed);
/// Allocate a block whose size is a multiple of the requested alignment. Release it with
/// `free`.
void * aligned_alloc(size_t alignment, size_t size);

/// Allocate storage for count elements and initialize every byte to zero.
void * calloc(size_t count, size_t size);

/// Release storage returned by an allocation function. A null pointer is accepted.
void free(void *ptr);

/// Allocate size bytes of uninitialized storage. Returns a null pointer on failure.
void * malloc(size_t size);

/// Resize a previously allocated block. For a nonzero size, failure leaves the old allocation intact.
void * realloc(void *ptr, size_t size);
/// Signal abnormal termination. Normal exit handlers do not run.
void abort(void);
/// Register a function for normal termination. Registered functions run in reverse order.
int atexit(void (*callback)(void));
/// Register a cleanup function for `quick_exit`. Normal termination uses a different list.
int at_quick_exit(void (*callback)(void));

/// Terminate the program normally with the given status.
void exit(int status);
/// Terminate immediately without running handlers registered by `atexit`.
void _Exit(int status);
/// Find an environment variable by name. A missing value returns `NULL`. Copy the string
/// before modifying the environment.
char * getenv(const char *name);
/// Run quick-exit handlers and terminate without the ordinary exit cleanup.
void quick_exit(int status);
/// Pass a command to the host command processor. Never build the command from untrusted
/// text.
int system(const char *command);
/// Locate a key in a sorted array. Use the same ordering as the sort and check for `NULL`
/// on a miss.
void * bsearch(const void *key, const void *base, size_t count, size_t size, int (*compare)(const void *, const void *));

/// Sort an array in place using a comparison callback.
void qsort(void *base, size_t count, size_t size, int (*compare)(const void *, const void *));

/// Compute the absolute value of a number.
int abs(int value);
/// Return the absolute value. The positive result must fit in the return type.
long labs(long value);
/// Return the absolute value. The positive result must fit in the return type.
long long llabs(long long value);
/// Compute quotient and remainder together. Read the `quot` and `rem` members. The divisor
/// must be nonzero.
div_t div(int numerator, int denominator);
/// Compute quotient and remainder together. Read the `quot` and `rem` members. The divisor
/// must be nonzero.
ldiv_t ldiv(long numerator, long denominator);
/// Compute quotient and remainder together. Read the `quot` and `rem` members. The divisor
/// must be nonzero.
lldiv_t lldiv(long long numerator, long long denominator);
/// Measure the next multibyte character using the active locale. A negative result
/// indicates an invalid sequence.
int mblen(const char *s, size_t size);
/// Convert one character between multibyte and wide representation under the current
/// locale. Check for conversion failure.
int mbtowc(wchar_t *out, const char *s, size_t size);
/// Convert one character between multibyte and wide representation under the current
/// locale. Check for conversion failure.
int wctomb(char *out, wchar_t ch);
/// Convert a string using the current locale. Allow room for the terminator and check for
/// `(size_t)-1`.
size_t mbstowcs(wchar_t *out, const char *s, size_t size);
/// Convert a string using the current locale. Allow room for the terminator and check for
/// `(size_t)-1`.
size_t wcstombs(char *out, const wchar_t *s, size_t size);
/// Pair of integer quotient and remainder fields named `quot` and `rem`.
typedef struct div_t div_t;
/// Pair of integer quotient and remainder fields named `quot` and `rem`.
typedef struct ldiv_t ldiv_t;
/// Pair of integer quotient and remainder fields named `quot` and `rem`.
typedef struct lldiv_t lldiv_t;
/// Portable status for reporting successful termination from `main` or `exit`.
#define EXIT_SUCCESS
/// Portable status for reporting unsuccessful termination from `main` or `exit`.
#define EXIT_FAILURE
/// Largest possible value produced by `rand`, inclusive.
#define RAND_MAX
