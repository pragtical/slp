/// Expands to an expression (not necessarily a compile-time constant) of type clock_t equal to the number of clock ticks per second, as returned by clock().
/// [cppreference](https://en.cppreference.com/w/c/chrono/CLOCKS_PER_SEC)
#define CLOCKS_PER_SEC

/// Pass this time base to `timespec_get` to request the current calendar time. Check for a zero return on failure.
#define TIME_UTC

/// Structure holding an interval broken down into seconds and nanoseconds.
/// [cppreference](https://en.cppreference.com/w/c/chrono/timespec)
typedef struct timespec timespec;

/// Structure holding a calendar date and time broken down into its components.
/// [cppreference](https://en.cppreference.com/w/c/chrono/tm)
typedef struct tm tm;
