/// Expands to an expression (not necessarily a compile-time constant) of type std::clock_t equal to the number of clock ticks per second, as returned by std::clock().
/// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/CLOCKS_PER_SEC)
#define CLOCKS_PER_SEC
/// Include `<ctime>` to use `TIME_UTC`.
#define TIME_UTC
/// Qualify names in `std` after including `<ctime>`.
namespace std {
  /// Converts given calendar time std::tm to a textual representation of the following fixed 25-character form: Www Mmm dd hh:mm:ss yyyy\n.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/asctime)
  char* asctime(const std::tm* time_ptr);
  /// Returns the approximate processor time used by the process since the beginning of an implementation-defined era related to the program's execution. To convert result value to seconds divide it by CLOCKS_PER_SEC.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/clock)
  std::clock_t clock();
  /// Arithmetic type capable of representing the process running time of implementation-defined range and precision.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/clock_t)
  class clock_t {
  };
  /// Converts given time since epoch to a calendar local time and then to a textual representation, as if by calling std::asctime(std::localtime(time)). The resulting string has the following format:
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/ctime)
  char* ctime(const std::time_t* time);
  /// Computes difference between two calendar times as std::time_t objects (time_end - time_beg) in seconds. If time_end refers to time point before time_beg then the result is negative.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/difftime)
  double difftime(std::time_t time_end, std::time_t time_beg);
  /// Converts given time since epoch as std::time_t value into calendar time, expressed in Coordinated Universal Time (UTC).
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/gmtime)
  std::tm* gmtime(const std::time_t* time);
  /// Converts given time since epoch as std::time_t value into calendar time, expressed in local time.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/localtime)
  std::tm* localtime(const std::time_t* time);
  /// Converts local calendar time to a time since epoch as a std::time_t object. time->tm_wday and time->tm_yday are ignored. The values in time are permitted to be outside their normal ranges.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/mktime)
  std::time_t mktime(std::tm* time);
  /// Converts the date and time information from a given calendar time tp to a null-terminated multibyte character string str according to format string format. Up to count bytes are written.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/strftime)
  std::size_t strftime(char* str, std::size_t count, const char* format, const std::tm* tp);
  /// Returns the current calendar time encoded as a std::time_t object, and also stores it in the object pointed to by arg, unless arg is a null pointer.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/time)
  std::time_t time(std::time_t* arg);
  /// Arithmetic type capable of representing times.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/time_t)
  class time_t {
  };
  /// Structure holding an interval broken down into seconds and nanoseconds.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/timespec)
  class timespec;
  /// Modifies the std::timespec object pointed to by ts to hold the current calendar time in the time base base.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/timespec_get)
  int timespec_get(std::timespec* ts, int base);
  /// Structure holding a calendar date and time broken down into its components.
  /// [cppreference](https://en.cppreference.com/w/cpp/chrono/c/tm)
  class tm {
  };
}
