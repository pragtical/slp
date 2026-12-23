/// The va_arg macro expands to an expression of type T that corresponds to the next parameter from the va_list ap.
/// [cppreference](https://en.cppreference.com/w/c/variadic/va_arg)
#define va_arg(ap, type)

/// The va_copy macro copies src to dest.
/// [cppreference](https://en.cppreference.com/w/c/variadic/va_copy)
#define va_copy(dest, src)

/// The va_end macro performs cleanup for an ap object initialized by a call to va_start or va_copy. va_end may modify ap so that it is no longer usable.
/// [cppreference](https://en.cppreference.com/w/c/variadic/va_end)
#define va_end(ap)

/// va_list is a complete object type suitable for holding the information needed by the macros va_start, va_copy, va_arg, and va_end.
/// [cppreference](https://en.cppreference.com/w/c/variadic/va_list)
typedef struct va_list va_list;

/// The va_start macro enables access to the variable arguments following the named argument parmN(until C23).
/// [cppreference](https://en.cppreference.com/w/c/variadic/va_start)
#define va_start(ap, last)
