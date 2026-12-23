import std.datetime.systime;

/// Converts from unix time (which uses midnight, January 1st, 1970 UTC as its epoch and seconds as its units) to "std time" (which uses midnight, January 1st, 1 A.D. UTC and hnsecs as its units).
long unixTimeToStdTime(long unixTime);

/// Converts std time (which uses midnight, January 1st, 1 A.D. UTC as its epoch and hnsecs as its units) to unix time (which uses midnight, January 1st, 1970 UTC as its epoch and seconds as its units).
T stdTimeToUnixTime(T = time_t)(long stdTime);

/// Converts from DOS file date/time to `SysTime`.
SysTime DosFileTimeToSysTime(DosFileTime dft, immutable TimeZone tz = LocalTime());

/// Converts from `SysTime` to DOS file date/time.
DosFileTime SysTimeToDosFileTime(scope SysTime sysTime);

/// The given array of `char` or random-access range of `char` or `ubyte` is expected to be in the format specified in RFC 5322 section 3.3 with the grammar rule `date-time`. It is the date-time format commonly used in internet messages such as e-mail and HTTP. The corresponding `SysTime` will be returned.
SysTime parseRFC822DateTime()(scope const char[] value);

/// The given array of `char` or random-access range of `char` or `ubyte` is expected to be in the format specified in RFC 5322 section 3.3 with the grammar rule `date-time`. It is the date-time format commonly used in internet messages such as e-mail and HTTP. The corresponding `SysTime` will be returned.
SysTime parseRFC822DateTime(R)(scope R value);
/// Format the fractional part of a second for inclusion in an ISO date and time string. `fracSecsToISOString(0) == ""`.
string fracSecsToISOString(int hnsecs, int prec = -1);
/// Format the fractional part of a second for inclusion in an ISO date and time string. `fracSecsToISOString(0) == ""`.
void fracSecsToISOString(W)(ref W writer, int hnsecs, int prec = -1);
/// Convert a duration expressed in hundred-nanosecond ticks into the specified time units and account for remaining ticks.
long getUnitsFromHNSecs(string units)(long hnsecs);
/// Convert a duration expressed in hundred-nanosecond ticks into the specified time units and account for remaining ticks.
long removeUnitsFromHNSecs(string units)(long hnsecs);
/// Skip comments and folding whitespace while parsing an Internet date.
R _stripCFWS(R)(R range);
/// Convert the digit sequence to the numeric component of a timestamp.
T _convDigits(T, R)(R str);
