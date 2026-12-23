import std.datetime.date;

/// Returns whether the given value is valid for the given unit type when in a time point. Naturally, a duration is not held to a particular range, but the values in a time point are (e.g. a month must be in the range of 1 - 12 inclusive).
bool valid(string units)(int value);

/// Returns whether the given day is valid for the given year and month.
bool valid(string units)(int year, int month, int day);

/// Params: units = The units of time to validate. value = The number to validate. file = The file that the `DateTimeException` will list if thrown. line = The line number that the `DateTimeException` will list if thrown.
void enforceValid(string units)(int value, string file = __FILE__, size_t line = __LINE__);

/// Because the validity of the day number depends on both on the year and month of which the day is occurring, take all three variables to validate the day.
void enforceValid(string units);

/// Returns the number of days from the current day of the week to the given day of the week. If they are the same, then the result is 0.
int daysToDayOfWeek(DayOfWeek currDoW, DayOfWeek dow);

/// Returns the number of months from the current months of the year to the given month of the year. If they are the same, then the result is 0.
int monthsToMonth(int currMonth, int month);

/// Whether the given Gregorian Year is a leap year.
bool yearIsLeapYear(int year);

/// Whether all of the given strings are valid units of time.
bool validTimeUnits(string[] units...);

/// Compares two time unit strings. `"years"` are the largest units and `"hnsecs"` are the smallest.
int cmpTimeUnits(string lhs, string rhs);
/// Return the number of days in the given month, accounting for leap years. `maxDay(1999, 1) == 31`.
ubyte maxDay(int year, int month);
/// Convert a duration expressed in hundred-nanosecond ticks into the specified time units and account for remaining ticks.
long splitUnitsFromHNSecs(string units)(ref long hnsecs);
/// Determine the weekday of a calendar date using the Gregorian calendar. `getDayOfWeek(SysTime(Date(1, 1, 1)).dayOfGregorianCal) == DayOfWeek.mon`.
DayOfWeek getDayOfWeek(int day);
/// Convert between the numeric month and its textual name for date formatting or parsing. `monthToString(Month.jan) == "Jan"`.
string monthToString(Month month);
/// Convert between the numeric month and its textual name for date formatting or parsing. `monthFromString(monthToString(month)) == month, month.to!string`.
Month monthFromString(T)(T monthStr);
