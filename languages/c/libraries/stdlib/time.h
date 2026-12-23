/// Estimate processor time used by the program. Divide elapsed ticks by `CLOCKS_PER_SEC` to
/// obtain seconds.
clock_t clock(void);
/// Return elapsed seconds between the first calendar time and the second.
double difftime(time_t end, time_t start);
/// Convert broken-down local time to calendar time and normalize the fields. Set `tm_isdst`
/// to -1 to request automatic DST detection.
time_t mktime(struct tm *time_info);
/// Return the current calendar time. A value of `(time_t)-1` means it was unavailable.
time_t time(time_t *result);
/// Fill a `struct timespec` using a supported base such as `TIME_UTC`. Zero indicates
/// failure.
int timespec_get(struct timespec *ts, int base);
/// Format a calendar time as text with a trailing newline. Copy the result before another
/// time conversion overwrites it.
char * asctime(const struct tm *time_info);
/// Format a calendar time as text with a trailing newline. Copy the result before another
/// time conversion overwrites it.
char * ctime(const time_t *timer);
/// Break down calendar time. Copy the returned structure before the next time conversion
/// and check for `NULL`.
struct tm * gmtime(const time_t *timer);
/// Break down calendar time. Copy the returned structure before the next time conversion
/// and check for `NULL`.
struct tm * localtime(const time_t *timer);
/// Format a broken-down time into a bounded buffer. For example, `%Y-%m-%d` produces a
/// numeric calendar date.
size_t strftime(char *buffer, size_t size, const char *format, const struct tm *time_info);
/// Implementation-defined calendar time. Use `difftime` for portable elapsed seconds.
typedef struct time_t time_t;
/// Processor time units returned by `clock`.
typedef struct clock_t clock_t;
