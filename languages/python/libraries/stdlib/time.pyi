"""
This module provides various functions to manipulate time values.
"""

altzone: int
"""
The offset of the local DST timezone, in seconds west of UTC, if one is defined. This is negative if the local DST timezone is east of UTC (as in Western Europe, including the UK).  Only use this if `daylight` is nonzero.  See note below.
"""

daylight: int
"""
Nonzero if a DST timezone is defined.  See note below.
"""

timezone: int
"""
The offset of the local (non-DST) timezone, in seconds west of UTC (negative in most of Western Europe, positive in the US, zero in the UK).  See note below.
"""

tzname: tuple[str, str]
"""
A tuple of two strings: the first is the name of the local non-DST timezone, the second is the name of the local DST timezone.  If no DST timezone is defined, the second string should not be used.  See note below.
"""

CLOCK_BOOTTIME: int
"""
Identical to `CLOCK_MONOTONIC`, except it also includes any time that the system is suspended.
"""

CLOCK_PROF: int
"""
High-resolution per-process timer from the CPU.
"""

CLOCK_UPTIME: int
"""
Time whose absolute value is the time the system has been running and not suspended, providing accurate uptime measurement, both absolute and interval.
"""

CLOCK_MONOTONIC: int
"""
Clock that cannot be set and represents monotonic time since some unspecified starting point.
"""

CLOCK_MONOTONIC_RAW: int
"""
Similar to `CLOCK_MONOTONIC`, but provides access to a raw hardware-based time that is not subject to NTP adjustments.
"""

CLOCK_PROCESS_CPUTIME_ID: int
"""
High-resolution per-process timer from the CPU.
"""

CLOCK_REALTIME: int
"""
Real-time clock.  Setting this clock requires appropriate privileges. The clock is the same for all processes.
"""

CLOCK_THREAD_CPUTIME_ID: int
"""
Thread-specific CPU-time clock.
"""

CLOCK_HIGHRES: int
"""
The Solaris OS has a `CLOCK_HIGHRES` timer that attempts to use an optimal hardware source, and may give close to nanosecond resolution. `CLOCK_HIGHRES` is the nonadjustable, high-resolution clock.
"""

CLOCK_UPTIME_RAW: int
"""
Clock that increments monotonically, tracking the time since an arbitrary point, unaffected by frequency or time adjustments and not incremented while the system is asleep.
"""

CLOCK_UPTIME_RAW_APPROX: int
"""
Like `CLOCK_UPTIME_RAW`, but the value is cached by the system at context switches and therefore has less accuracy.
"""

CLOCK_MONOTONIC_RAW_APPROX: int
"""
Similar to `CLOCK_MONOTONIC_RAW`, but reads a value cached by the system at context switch and hence has less accuracy.
"""

CLOCK_TAI: int
"""
Reference `time.CLOCK_TAI` by name instead of assuming a particular numeric value. Check availability with `hasattr(time, 'CLOCK_TAI')` on other platforms.
"""

class struct_time(_TimeTuple):
  """
  The time value as returned by gmtime(), localtime(), and strptime(), and accepted by asctime(), mktime() and strftime(). May be considered as a sequence of 9 integers.
  """

  tm_year: int
  """
  year, for example, 1993
  """

  tm_mon: int
  """
  month of year, range [1, 12]
  """

  tm_mday: int
  """
  day of month, range [1, 31]
  """

  tm_hour: int
  """
  hours, range [0, 23]
  """

  tm_min: int
  """
  minutes, range [0, 59]
  """

  tm_sec: int
  """
  seconds, range [0, 61])
  """

  tm_wday: int
  """
  day of week, range [0, 6], Monday is 0
  """

  tm_yday: int
  """
  day of year, range [1, 366]
  """

  tm_isdst: int
  """
  1 if summer time is in effect, 0 if not, and -1 if unknown
  """

  tm_zone: str
  """
  abbreviation of timezone name
  """

  tm_gmtoff: int
  """
  offset from UTC in seconds
  """

def asctime(time_tuple: _TimeTuple | struct_time=..., /) -> str:
  """
  Convert a time tuple to a string, e.g. 'Sat Jun 06 16:26:11 1998'. When the time tuple is not present, current time as returned by localtime() is used.
  """
  ...

def ctime(seconds: _SupportsFloatOrIndex | None=None, /) -> str:
  """
  Convert a time in seconds since the Epoch to a string in local time. This is equivalent to asctime(localtime(seconds)). When 'seconds' is not passed in, convert the current time instead.
  """
  ...

def gmtime(seconds: _SupportsFloatOrIndex | None=None, /) -> struct_time:
  """
  Convert seconds since the Epoch to a time tuple expressing UTC (a.k.a. GMT). When 'seconds' is not passed in, convert the current time instead.
  """
  ...

def localtime(seconds: _SupportsFloatOrIndex | None=None, /) -> struct_time:
  """
  Convert seconds since the Epoch to a time tuple expressing local time. When 'seconds' is not passed in, convert the current time instead.
  """
  ...

def mktime(time_tuple: _TimeTuple | struct_time, /) -> float:
  """
  Convert a time tuple in local time to seconds since the Epoch. Note that mktime(gmtime(0)) will not generally return zero for most time zones; instead the returned value will either be equal to that of the timezone or altzone attributes on the time module.
  """
  ...

def sleep(seconds: _SupportsFloatOrIndex, /) -> None:
  """
  Delay execution for a given number of seconds. The argument may be a floating-point number for subsecond precision.
  """
  ...

def strftime(format: str, time_tuple: _TimeTuple | struct_time=..., /) -> str:
  """
  Convert a time tuple to a string according to a format specification. See the library reference manual for formatting codes. When the time tuple is not present, current time as returned by localtime() is used.
  """
  ...

def strptime(data_string: str, format: str='%a %b %d %H:%M:%S %Y', /) -> struct_time:
  """
  Parse a string to a time tuple according to a format specification. See the library reference manual for formatting codes (same as strftime()).
  """
  ...

def time() -> float:
  """
  Return the current time in seconds since the Epoch. Fractions of a second may be present if the system clock provides them.
  """
  ...

def tzset() -> None:
  """
  Initialize, or reinitialize, the local timezone to the value stored in os.environ['TZ']. The TZ environment variable should be specified in standard Unix timezone format as documented in the tzset man page (eg. 'US/Eastern', 'Europe/Amsterdam'). Unknown timezones will silently fall back to UTC. If the TZ environment variable is not set, the local timezone is set to the systems best guess of wallclock time.
  """
  ...

def get_clock_info(name: Literal['monotonic', 'perf_counter', 'process_time', 'time', 'thread_time'], /) -> _ClockInfo:
  """
  Get information of the specified clock.
  """
  ...

def monotonic() -> float:
  """
  Monotonic clock, cannot go backward.
  """
  ...

def perf_counter() -> float:
  """
  Performance counter for benchmarking.
  """
  ...

def process_time() -> float:
  """
  Process time for profiling: sum of the kernel and user-space CPU time.
  """
  ...

def clock_getres(clk_id: int, /) -> float:
  """
  Return the resolution (precision) of the specified clock clk_id.
  """
  ...

def clock_gettime(clk_id: int, /) -> float:
  """
  Return the time of the specified clock clk_id as a float.
  """
  ...

def clock_settime(clk_id: int, time: float, /) -> None:
  """
  Set the time of the specified clock clk_id.
  """
  ...

def clock_gettime_ns(clk_id: int, /) -> int:
  """
  Return the time of the specified clock clk_id as nanoseconds (int).
  """
  ...

def clock_settime_ns(clock_id: int, time: int, /) -> int:
  """
  Set the time of the specified clock clk_id with nanoseconds.
  """
  ...

def pthread_getcpuclockid(thread_id: int, /) -> int:
  """
  Return the clk_id of a thread's CPU time clock.
  """
  ...

def monotonic_ns() -> int:
  """
  Monotonic clock, cannot go backward, as nanoseconds.
  """
  ...

def perf_counter_ns() -> int:
  """
  Performance counter for benchmarking as nanoseconds.
  """
  ...

def process_time_ns() -> int:
  """
  Process time for profiling as nanoseconds: sum of the kernel and user-space CPU time.
  """
  ...

def time_ns() -> int:
  """
  Return the current time in nanoseconds since the Epoch.
  """
  ...

def thread_time() -> float:
  """
  Thread time for profiling: sum of the kernel and user-space CPU time.
  """
  ...

def thread_time_ns() -> int:
  """
  Thread time for profiling as nanoseconds: sum of the kernel and user-space CPU time.
  """
  ...
